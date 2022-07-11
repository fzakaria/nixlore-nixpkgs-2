From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: alpha28 -> alpha34
Date: Mon, 11 Jul 2022 12:42:00 +0000
Message-ID: <181097.c1180362668@nixpkgs.nixlore.dev>
In-Reply-To: <181097@nixpkgs.nixlore.dev>
References: <181097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181097#issuecomment-1180362668
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build currently fails with:
```
In file included from steam_base.cpp:1:
./steam_internal.h:5:10: fatal error: 'steamworks/public/steam/steam_api_common.h' file not found
#include "steamworks/public/steam/steam_api_common.h"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:143: obj-opt/steam_base.o] Error 1
make: *** [Makefile:130: all] Error 2
```
