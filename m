From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 21 Nov 2021 05:04:54 +0000
Message-ID: <146583.rc753748133@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc753699463@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc753699463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r753748133
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, fetchpatch, buildPackages
> +{ stdenv, lib, fetchurl, fetchpatch, buildPackages, pkgs

`pkgsCross` should basically never be used inside packages.

I wish it were in fact impossible (`pkgsCross` either not existing or slapped on after the fact) but there are a few odds and and and old grandfathered in things that I don't have the energy to fight.
