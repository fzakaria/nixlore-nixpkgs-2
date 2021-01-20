From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 0ad: fix build by using gcc9Stdenv
Date: Wed, 20 Jan 2021 15:18:37 +0000
Message-ID: <108761.c763703510@nixpkgs.nixlore.dev>
In-Reply-To: <108761@nixpkgs.nixlore.dev>
References: <108761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108761#issuecomment-763703510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/sqn534jb4zl5sikbyshhf74z3hwi7bjj-0ad-0.0.23b.drv' failed with exit code 2; last 10 log lines:
  NetClient.cpp
  In file included from ../../../source/scriptinterface/ScriptVal.h:21,
                   from ../../../source/network/NetClient.h:24,
                   from ../../../source/network/NetClient.cpp:20:
  ../../../source/scriptinterface/ScriptTypes.h:60:10: fatal error: jspubtd.h: No such file or directory
     60 | #include "jspubtd.h"
        |          ^~~~~~~~~~~
  compilation terminated.
  make[1]: *** [network.make:139: obj/network_Release/NetClient.o] Error 1
  make: *** [Makefile:71: network] Error 2
cannot build derivation '/nix/store/nk6rfk14dk742mj0dgrz00k224pdwgcx-zeroad-0.0.23b.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hci8pi1afrjlpg4xv52bk720z2c3zm7f-env.drv': 1 dependencies couldn't be built
```
