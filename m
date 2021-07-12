From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Mon, 12 Jul 2021 18:39:15 +0000
Message-ID: <129950.rc668167383@nixpkgs.nixlore.dev>
In-Reply-To: <129950.rc667538693@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev> <129950.rc667538693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#discussion_r668167383
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
> @@ -1,20 +1,50 @@
> [...]
> - boost, libtool, perlPackages }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, perl
> +, swig
> +, gd
> +, python2

Indeed, I've managed to get this building with `python3`.  Changes pushed.
