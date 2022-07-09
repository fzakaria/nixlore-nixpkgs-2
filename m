From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: Drop package and plugins
Date: Sat, 09 Jul 2022 08:47:22 +0000
Message-ID: <180544.rc917243930@nixpkgs.nixlore.dev>
In-Reply-To: <180544.rc916325719@nixpkgs.nixlore.dev>
References: <180544@nixpkgs.nixlore.dev> <180544.rc916325719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180544#discussion_r917243930
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/d-seams/default.nix b/pkgs/applications/science/chemistry/d-seams/default.nix
> @@ -1,7 +1,7 @@
> -{ clangStdenv, fetchFromGitHub, catch2, rang, fmt, libyamlcpp, cmake
> +{ clang9Stdenv, fetchFromGitHub, catch2, rang, fmt, libyamlcpp, cmake
>  , eigen, lua, luaPackages, liblapack, blas, lib, boost, gsl }:
>  
> -clangStdenv.mkDerivation rec {
> +clang9Stdenv.mkDerivation rec {

Ups this was a mistake :) Thank you for noticing
