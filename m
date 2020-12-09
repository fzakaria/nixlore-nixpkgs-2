From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpine-make-vm-image: 0.6.0 -> 0.7.0
Date: Wed, 09 Dec 2020 00:32:13 +0000
Message-ID: <106342.c741318095@nixpkgs.nixlore.dev>
In-Reply-To: <106342@nixpkgs.nixlore.dev>
References: <106342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106342#issuecomment-741318095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin:

```
building '/nix/store/0lc779bk0c0f0kyhvakyl240c8lkyl0n-apk-tools-2.10.5.drv'...
unpacking sources
unpacking source archive /nix/store/720yapms12br0qfd0px2k9m4h263asiv-apk-tools-2.10.5.tar.xz
source root is apk-tools-2.10.5
setting SOURCE_DATE_EPOCH to timestamp 1582035588 of file apk-tools-2.10.5/test/version.sh
patching sources
configuring
no configure script, doing nothing
building
build flags: -j4 -l4 SHELL=/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash SBINDIR=\$\(out\)/bin LIBDIR=\$\(out\)/lib LUA_LIBDIR=\$\(out\)/lib/lua/5.3 MANDIR=\$\(out\)/share/man DOCDIR=\$\(out\)/share/doc/apk INCLUDEDIR=\$\(out\)/include PKGCONFIGDIR=\$\(out\)/lib/pkgconfig
  GENERR  libfetch/ftperr.h
  GENERR  libfetch/httperr.h
  CC      libfetch/common.o
/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash: gcc: command not found
  CC      libfetch/file.o
  CC      libfetch/fetch.o
make[1]: *** [Make.rules:202: libfetch/common.o] Error 127
make[1]: *** Waiting for unfinished jobs....
/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash: gcc: command not found
/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash: gcc: command not found
make[1]: *** [Make.rules:202: libfetch/fetch.o] Error 127
make[1]: *** [Make.rules:202: libfetch/file.o] Error 127
  CC      libfetch/ftp.o
/nix/store/pmmh1dl7kmxi2xpagknl9qqa4wr7vv9c-bash-4.4-p23/bin/bash: gcc: command not found
make[1]: *** [Make.rules:202: libfetch/ftp.o] Error 127
make: *** [Make.rules:288: libfetch/] Error 2
builder for '/nix/store/0lc779bk0c0f0kyhvakyl240c8lkyl0n-apk-tools-2.10.5.drv' failed with exit code 2
cannot build derivation '/nix/store/r5pmvgic9218mrrkl4sl6j4jns8csbv7-alpine-make-vm-image-0.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r5pmvgic9218mrrkl4sl6j4jns8csbv7-alpine-make-vm-image-0.6.0.drv' failed
```
