From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Tue, 12 Jan 2021 12:04:16 +0000
Message-ID: <108991.rc555720970@nixpkgs.nixlore.dev>
In-Reply-To: <108991.rc554656130@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev> <108991.rc554656130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#discussion_r555720970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -1,24 +1,43 @@
> -{ stdenv, fetchurl, pkgconfig, glib, zlib, libpng, cmake }:
> -
> -stdenv.mkDerivation rec {
> +{ stdenv, fetchFromGitHub, pkgconfig, glib, zlib, libpng, cmake }:
> +let

There is always a new line between }: and the mkDerivation function. Styling is not defined by nixpkgs-fmt but by the contribution guide which I am to lazy to check. nixpkgs-fmt could do whatever and it wouldn't be right.
