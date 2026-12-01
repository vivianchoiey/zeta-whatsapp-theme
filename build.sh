#!/bin/sh
# src/whatsapp.js 를 고친 뒤 실행: 유저스크립트 파일을 다시 만듦 (버전은 헤더에서 직접 올리기)
cd "$(dirname "$0")"
sed -n '1,/^\/\/ ==\/UserScript==/p' zeta-whatsapp.user.js > /tmp/hdr.txt
{ cat /tmp/hdr.txt; echo; cat src/whatsapp.js; } > zeta-whatsapp.user.js
