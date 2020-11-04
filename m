From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: add missing dependencies
Date: Wed, 04 Nov 2020 15:34:52 +0000
Message-ID: <95675.c721803557@nixpkgs.nixlore.dev>
In-Reply-To: <95675@nixpkgs.nixlore.dev>
References: <95675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95675#issuecomment-721803557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 95675` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- far2l
- fff

  2 packages failed to build:

- eureka-editor
- manim

  4 packages built:

- alacritty
- gitAndTools.git-open
- mkvtoolnix-cli
- xdg_utils
```
src/main.cc:55:10: fatal error: 'OSXCalls.h' file not found
#include "OSXCalls.h"
         ^~~~~~~~~~~~
5 warnings and 1 error generated.
make: *** [Makefile:120: obj_linux/main.o] Error 1
make: *** Waiting for unfinished jobs....
```
