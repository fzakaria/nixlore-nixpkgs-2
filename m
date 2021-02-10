From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] montserrat: 1.0 -> 7.210
Date: Wed, 10 Feb 2021 08:28:22 +0000
Message-ID: <112527.rc573532263@nixpkgs.nixlore.dev>
In-Reply-To: <112527.patch.0e931bc5e79c@nixpkgs.nixlore.dev>
References: <112527@nixpkgs.nixlore.dev> <112527.patch.0e931bc5e79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112527#discussion_r573532263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/montserrat/default.nix b/pkgs/data/fonts/montserrat/default.nix
> @@ -1,29 +1,28 @@
> -# Originally packaged for ArchLinux.
> -#
> -# https://aur.archlinux.org/packages/ttf-montserrat/
> +{ stdenv, lib, fetchFromGitHub }:
>  
> -{ lib, fetchzip }:
> +stdenv.mkDerivation rec {

fonts normally do not use mkDerivation but just the fetch part and postFetch to move files.
