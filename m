From: "yoctocell" <yoctocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 20:20:34 +0000
Message-ID: <115419.rc589721273@nixpkgs.nixlore.dev>
In-Reply-To: <115419.rc589639032@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.rc589639032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r589721273
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
> @@ -1,68 +1,81 @@
> [...]
> +, pkg-config
> +, libffi
> +, libtool
> +, readline
> +, gmp
> +, boehmgc
> +, libunistring
>  , coverageAnalysis ? null

It seems to be a function which takes the big attribute set as the argument, unless `coverageAnalysis` is provided, it will just use `stdenv.mkDerivation` to build the package.
