From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lensfun: update lensfun databases
Date: Tue, 12 Jan 2021 14:30:38 +0000
Message-ID: <108991.rc555813262@nixpkgs.nixlore.dev>
In-Reply-To: <108991.rc554656130@nixpkgs.nixlore.dev>
References: <108991@nixpkgs.nixlore.dev> <108991.rc554656130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108991#discussion_r555813262
X-GitHub-Login: flokli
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

fine, I updated it manually, but as my editor does nixpkgs-fmt a lot of stuff automatically, it's good to get this fixed. I commented at https://github.com/nix-community/nixpkgs-fmt/issues/218#issuecomment-758693665.
