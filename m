From: "alexdewar" <alexdewar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 5.15 is not building
Date: Sat, 06 Nov 2021 15:51:32 +0000
Message-ID: <144894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144894
X-GitHub-Login: alexdewar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently getting this compile error:
```
/build/source/core/rtw_br_ext.c:20:11: fatal error: net/ipx.h: No such file or directory
   20 |  #include <net/ipx.h>
      |           ^~~~~~~~~~~
compilation terminated.
  CC [M]  /build/source/core/rtw_odm.o
make[2]: *** [/nix/store/d18kiynsgvbcs4sgnm3722y8jn7mkws6-linux-5.15-dev/lib/modules/5.15.0/source/scripts/Makefile.build:277: /build/source/core/rtw_br_ext.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144894
