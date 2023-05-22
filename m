From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Mon, 22 May 2023 16:56:42 +0000
Message-ID: <229718.c1557573335@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1557573335
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I think this is ready for staging.

(Results on master, where I can at least pull the prereqs from cache):

```
$ nix-build ~/programming/nix/nixpkgs -A emscriptenPackages.json_c -A emscriptenPackages.zlib -A emscripten -A emscriptenPackages.libxml2 -A emscriptenPackages.xmlmirror -A binaryen
/nix/store/1ilwpk80dl7f4kb11sf6iczz55l6g74r-emscripten-json-c-0.16
/nix/store/rsks0vw7l26qasw080wagz79x6bsd8pw-emscripten-zlib-1.2.13
/nix/store/g5sil48v6pjr1rlf087mqkxbzma8vjpd-emscripten-3.1.39
/nix/store/pycyj2iafcyhl3nm0y4dnp08chkj1zrq-emscripten-libxml2-2.10.4-bin
/nix/store/xpmi39bp1pkx441ya02gjrfwqymz1gbv-emscripten-xmlmirror-unstable-2016-06-05
/nix/store/y847yx7s5dqdqdrn7v18s5csv1c2ilfl-binaryen-113
```
