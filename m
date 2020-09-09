From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlton: fix build
Date: Wed, 09 Sep 2020 18:17:27 +0000
Message-ID: <97576.rc485821484@nixpkgs.nixlore.dev>
In-Reply-To: <97576.rc485818756@nixpkgs.nixlore.dev>
References: <97576@nixpkgs.nixlore.dev> <97576.rc485818756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97576#discussion_r485821484
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, fetchgit, patchelf, gmp }:
> +{ stdenv, fetchurl, fetchgit, patchelf, gmp, which }:
>  rec {
>    mlton20130715 = import ./20130715.nix {

Good point.  I've changed it.
