From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: build on darwin
Date: Tue, 13 Jun 2023 13:15:31 +0000
Message-ID: <237401.c1589294560@nixpkgs.nixlore.dev>
In-Reply-To: <237401@nixpkgs.nixlore.dev>
References: <237401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237401#issuecomment-1589294560
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: attribute 'clang15Stdenv' missing
> 
>        at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/servers/clickhouse/default.nix:26:10:
> 
>            25|     if stdenv.isDarwin
>            26|     then darwin.apple_sdk_11_0.clang15Stdenv
>              |          ^
>            27|     else stdenv).mkDerivation;
> ```
> 
> ```
> $ NIXPKGS_ALLOW_ALIASES=0 nix-instantiate -A [darwin.apple](http://darwin.apple/)_sdk_11_0.clang15Stdenv --system aarch64-darwin
> warning: you did not specify '--add-root'; the result might be removed by the garbage collector
> /nix/store/cb297nvflk9z6ji23kgrr44yl3a8ljnl-stdenv-darwin.drv
> ```
> 
> Any ideas?

https://github.com/NixOS/nixpkgs/pull/234691
