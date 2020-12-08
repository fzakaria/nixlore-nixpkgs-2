From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:20:27 +0000
Message-ID: <105026.rc538023233@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.eb8f8afac7a5@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.eb8f8afac7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538023233
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -1,25 +1,48 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, pkgsBuildBuild, cmake, python3, ncurses }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "libtapi";
> -  version = "1000.10.8"; # determined by looking at VERSION.txt
> -
> +  version = "1100.0.11";

Note to myself to verify iOS cross-compilation still works after this
