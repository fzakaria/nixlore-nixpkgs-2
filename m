From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Sat, 19 Jun 2021 02:23:58 +0000
Message-ID: <127355.c864342696@nixpkgs.nixlore.dev>
In-Reply-To: <127355@nixpkgs.nixlore.dev>
References: <127355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355#issuecomment-864342696
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails on macOS:
> 
> ```
> building '/nix/store/4ysqcig9hv69z232hslhw0cxjhsk4ljg-programmer-calculator-2.1.drv'...
> unpacking sources
> unpacking source archive /nix/store/wlwlah3xxfhwbm76sjzdm0r5hf29rk53-source
> source root is source
> patching sources
> configuring
> no configure script, doing nothing
> building
> build flags: SHELL=/nix/store/xxfxh4npdlp0w5winp2f17ji1yxdivn3-bash-4.4-p23/bin/bash
> gcc -Wall -Wextra -g -Werror=missing-declarations -Werror=redundant-decls -Iinclude -c src/draw.c -o src/draw.o
> /nix/store/xxfxh4npdlp0w5winp2f17ji1yxdivn3-bash-4.4-p23/bin/bash: gcc: command not found
> make: *** [Makefile:41: src/draw.o] Error 127
> builder for '/nix/store/4ysqcig9hv69z232hslhw0cxjhsk4ljg-programmer-calculator-2.1.drv' failed with exit code 2
> error: build of '/nix/store/4ysqcig9hv69z232hslhw0cxjhsk4ljg-programmer-calculator-2.1.drv' failed
> ```
> 
> Adding `ghc` to the `buildInputs` fixes it for me.

Thank you, fixed!
