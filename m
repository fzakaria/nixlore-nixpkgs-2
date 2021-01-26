From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: 4.3.4 -> 5.1.0
Date: Tue, 26 Jan 2021 22:29:32 +0000
Message-ID: <110889.rc564878147@nixpkgs.nixlore.dev>
In-Reply-To: <110889.patch.308ee1ca1158@nixpkgs.nixlore.dev>
References: <110889@nixpkgs.nixlore.dev> <110889.patch.308ee1ca1158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110889#discussion_r564878147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxc/default.nix b/pkgs/development/libraries/libxc/default.nix
> @@ -1,32 +1,39 @@
> -{ lib, stdenv, fetchurl, gfortran, perl }:
> +{ lib, stdenv, fetchFromGitLab, cmake, gfortran, perl }:
>  
>  let
> -  version = "4.3.4";
> +  version = "5.1.0";
>  
>  in stdenv.mkDerivation {

Can you remove the let in?
