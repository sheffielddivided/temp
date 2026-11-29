#!/usr/bin/env bash
# Legger til ?v=<hash av innholdet> på app.js og style.css i index.html, slik at
# nettlesere henter nye filer når koden endres (GitHub Pages mellomlagrer i 10 min,
# og enkelte nettlesere enda lenger). Kjøres på kopien i _site, ikke i repoet.
set -euo pipefail
dir="${1:?bruk: stamp.sh <mappe med index.html>}"
for f in app.js style.css; do
  h=$(sha1sum "$dir/$f" | cut -c1-10)
  sed -i "s|\"$f\"|\"$f?v=$h\"|" "$dir/index.html"
done
grep -E 'app\.js|style\.css' "$dir/index.html"
