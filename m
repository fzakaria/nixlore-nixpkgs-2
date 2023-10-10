From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 22:05:43 +0000
Message-ID: <251527.c1756334151@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#issuecomment-1756334151
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly there is still an error:
> 
> ```
>        error: attribute 'aarch64' missing
> 
>        at /Users/ayke/src/tinygo/nixpkgs/pkgs/development/compilers/tinygo/default.nix:36:48:
> 
>            35|     # GDB upstream does not support ARM darwin
>            36|     ${lib.optionalString (!(stdenv.isDarwin && stdenv.aarch64)) "ln -s ${gdb}/bin/gdb $out/gdb-multiarch" }
>              |                                                ^
>            37|   '';
> ```
> 
> I think you meant to use `stdenv.isAarch64`?

yes indeed, too early in the morning :-)
