From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Sun, 11 Jul 2021 21:36:45 +0000
Message-ID: <129950.rc667538693@nixpkgs.nixlore.dev>
In-Reply-To: <129950.patch.a3f4b6f890d6@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev> <129950.patch.a3f4b6f890d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#discussion_r667538693
X-GitHub-Login: SuperSandro2000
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

Can we use python3 instead?
