From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk3: restore x11 support on darwin
Date: Sun, 01 Aug 2021 04:01:30 +0000
Message-ID: <132239.c890444123@nixpkgs.nixlore.dev>
In-Reply-To: <132239@nixpkgs.nixlore.dev>
References: <132239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132239#issuecomment-890444123
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
keybinder-3.0 v0.3.2

Prefix............... : /nix/store/f2312gwkrida11m5ks5klxxh2463hpjv-keybinder3-0.3.2
GTK version ......... : gtk+-3.0
libkeybinder ........ : yes
gobject-introspection : yes
gtk-doc ............. : no

Now type make to compile
Then su to root and type: make install

@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/715y5lnw12vdcc3hh9sc9vbkdi6c83x6-bash-4.4-p23/bin/bash
Making all in libkeybinder
make[1]: Entering directory '/private/tmp/nix-build-keybinder3-0.3.2.drv-0/source/libkeybinder'
  CC     bind.lo
bind.c:30:10: fatal error: 'gdk/gdkx.h' file not found
#include <gdk/gdkx.h>
         ^~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:424: bind.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-keybinder3-0.3.2.drv-0/source/libkeybinder'
make: *** [Makefile:359: all-recursive] Error 1
```
