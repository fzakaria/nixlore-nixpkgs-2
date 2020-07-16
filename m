From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.23.0 -> 1.23.2
Date: Thu, 16 Jul 2020 15:59:15 +0000
Message-ID: <93274.c659507343@nixpkgs.nixlore.dev>
In-Reply-To: <93274@nixpkgs.nixlore.dev>
References: <93274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93274#issuecomment-659507343
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to biuld on Darwin:

```
builder for '/nix/store/f7kdl9513absm3icf4904krf0dlbb8dm-netdata-1.23.2.drv' failed with exit code 2; last 10 log lines:
  Undefined symbols for architecture x86_64:
    "_mempcpy", referenced from:
        _aclk_stats_main_thread in aclk_stats.o
  ld: symbol(s) not found for architecture x86_64
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make[2]: *** [Makefile:4327: netdata] Error 1
  make[2]: Leaving directory '/private/var/folders/v5/83p3n3f546nc81syhhrfs9mr0000gn/T/nix-build-netdata-1.23.2.drv-0/source'
  make[1]: *** [Makefile:5460: all-recursive] Error 1
  make[1]: Leaving directory '/private/var/folders/v5/83p3n3f546nc81syhhrfs9mr0000gn/T/nix-build-netdata-1.23.2.drv-0/source'
  make: *** [Makefile:2947: all] Error 2
cannot build derivation '/nix/store/mcxvg56vncl1zmpk2ahw1mqwcs6pfw6y-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 22 copied (38.8 MiB), 7.6 MiB DL]
error: build of '/nix/store/mcxvg56vncl1zmpk2ahw1mqwcs6pfw6y-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/93274
1 package failed to build:
netdata

```
