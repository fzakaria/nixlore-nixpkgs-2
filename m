From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.18.2 -> 4.18.3
Date: Wed, 04 Nov 2020 01:22:10 +0000
Message-ID: <102615.c721459832@nixpkgs.nixlore.dev>
In-Reply-To: <102615@nixpkgs.nixlore.dev>
References: <102615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102615#issuecomment-721459832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102615` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.py3status
- python38Packages.py3status

  5 packages failed to build:

- i3
- powerline (python38Packages.powerline)
- python37Packages.i3ipc
- python37Packages.powerline
- python38Packages.i3ipc
```
make[1]: Entering directory '/private/tmp/nix-build-i3-4.18.3.drv-0/i3-4.18.3'
  CC       src/i3-assignments.o
  CC       src/i3-bindings.o
  CC       src/i3-click.o
  CC       src/i3-commands.o
In file included from src/commands.c:10:
In file included from ./../i3-4.18.3/include/all.h:43:
In file included from ./../i3-4.18.3/include/data.h:12:
./../i3-4.18.3/include/libi3.h:23:10: fatal error: 'cairo/cairo-xcb.h' file not found
#include <cairo/cairo-xcb.h>
         ^~~~~~~~~~~~~~~~~~~
In file included from src/bindings.c:9:
In file included from ./../i3-4.18.3/include/all.h:43:
In file included from ./../i3-4.18.3/include/data.h:12:
./../i3-4.18.3/include/libi3.h:23:10: fatal error: 'cairo/cairo-xcb.h' file not found
#include <cairo/cairo-xcb.h>
         ^~~~~~~~~~~~~~~~~~~
1 error generated.
In file included from src/assignments.c:10:
In file included from ./../i3-4.18.3/include/all.h:43:
In file included from ./../i3-4.18.3/include/data.h:12:
./../i3-4.18.3/include/libi3.h:23:10: fatal error: 'cairo/cairo-xcb.h' file not found
#include <cairo/cairo-xcb.h>
         ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:2209: src/i3-bindings.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [Makefile:2195: src/i3-assignments.o] Error 1
In file included from src/click.c:10:
In file included from ./../i3-4.18.3/include/all.h:43:
In file included from ./../i3-4.18.3/include/data.h:12:
./../i3-4.18.3/include/libi3.h:23:10: fatal error: 'cairo/cairo-xcb.h' file not found
#include <cairo/cairo-xcb.h>
         ^~~~~~~~~~~~~~~~~~~
1 error generated.
1 error generated.
make[1]: *** [Makefile:2237: src/i3-commands.o] Error 1
make[1]: *** [Makefile:2223: src/i3-click.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-i3-4.18.3.drv-0/i3-4.18.3'
make: *** [Makefile:1334: all] Error 2
```
