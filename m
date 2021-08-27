From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Fri, 27 Aug 2021 23:26:55 +0000
Message-ID: <135711.rc697763846@nixpkgs.nixlore.dev>
In-Reply-To: <135711.patch.ac9c414091cf@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev> <135711.patch.ac9c414091cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#discussion_r697763846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -1,66 +1,29 @@
> [...]
> -, verilog
> -, xorg
> -, yices
> -, zlib
> -, ghc
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoconf, automake, fontconfig
> +, gmp-static, gperf, libX11, libpoly, perl, flex, bison, pkg-config, itktcl
> +, incrtcl, tcl, tk, verilog, xorg, yices, zlib, ghc, asciidoctor, tex # docs

Please revert this. It will get formatted like it was before in the future anyway.
