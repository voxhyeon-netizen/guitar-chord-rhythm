#!/bin/bash
# 기타판에서 고친 것을 우쿨렐레판에 그대로 옮깁니다.
# 곡(songs), 악기 설정(app-config.js), 서버 포트(serve.py), 올리기 설정은 건드리지 않습니다.
cd "$(dirname "$0")" || exit 1
HERE="$(pwd)"
THERE="$HOME/Desktop/쿵치타치 우쿨렐레"
pause() { echo ""; read -r -p "Enter 키를 누르면 창을 닫습니다…" _; }

echo "=== 우쿨렐레판을 기타판과 맞추기 ==="
echo ""
echo "  기타판:     $HERE"
echo "  우쿨렐레판: $THERE"
echo ""

if [ ! -d "$THERE" ]; then
  echo "❌ 우쿨렐레판 폴더를 찾지 못했습니다."
  echo "   위 경로에 폴더가 있어야 합니다."
  pause; exit 1
fi

read -r -p "우쿨렐레판의 화면·기능 파일을 기타판 것으로 덮어씁니다. 계속할까요? (y/n) " YN
[ "$YN" = "y" ] || [ "$YN" = "Y" ] || { echo "취소했습니다."; pause; exit 0; }

FILES=(index.html sw.js 진단.html "곡 추가하는 법.html" css/style.css
       js/main.js js/storage.js js/chords.js js/play.js js/audio.js
       js/editor.js js/gate.js js/mic.js js/strum.js)

n=0
for f in "${FILES[@]}"; do
  if [ -f "$HERE/$f" ]; then
    mkdir -p "$THERE/$(dirname "$f")"
    cp "$HERE/$f" "$THERE/$f" && n=$((n+1))
  fi
done

echo ""
echo "✅ 파일 $n 개를 맞췄습니다."
echo "   건드리지 않은 것: 곡(songs), 악기 설정(js/app-config.js),"
echo "   서버 포트(serve.py), 올리기 설정(웹에올리기.command)"
echo ""
echo "   우쿨렐레판도 웹에 올리려면 그 폴더의 '웹에올리기.command' 를 눌러주세요."
pause
