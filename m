From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdnsd: fix build
Date: Thu, 07 Jul 2022 20:20:33 +0000
Message-ID: <180526.c1178179730@nixpkgs.nixlore.dev>
In-Reply-To: <180526@nixpkgs.nixlore.dev>
References: <180526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180526#issuecomment-1178179730
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/x79m2v5jjijvlrpy9721pxfw74had61m-pdnsd-1.2.9a-par.drv' failed with exit code 2; last 10 log lines:
  #include <linux/if.h>
           ^~~~~~~~~~~~
  1 error generated.
  make[3]: *** [Makefile:339: pdnsd-conf-parser.o] Error 1
  make[3]: Leaving directory '/private/tmp/nix-build-pdnsd-1.2.9a-par.drv-0/pdnsd-1.2.9a/src'
  make[2]: *** [Makefile:607: all-recursive] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-pdnsd-1.2.9a-par.drv-0/pdnsd-1.2.9a/src'
  make[1]: *** [Makefile:270: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-pdnsd-1.2.9a-par.drv-0/pdnsd-1.2.9a'
  make: *** [Makefile:202: all] Error 2
```
@ofborg build pdnsd
