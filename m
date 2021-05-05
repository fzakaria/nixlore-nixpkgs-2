From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Disnix update
Date: Wed, 05 May 2021 21:12:25 +0000
Message-ID: <121823.rc626900345@nixpkgs.nixlore.dev>
In-Reply-To: <121823.patch.9f120c34e674@nixpkgs.nixlore.dev>
References: <121823@nixpkgs.nixlore.dev> <121823.patch.9f120c34e674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121823#discussion_r626900345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
> @@ -1,18 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool , pkg-config, glib, libxml2, libxslt, getopt, libiconv, gettext, nix, disnix, libnixxml }:
> +{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool , pkg-config, glib, libxml2, libxslt, getopt, libiconv, gettext, nix, disnix }:
>  
>  stdenv.mkDerivation rec {
> -  version="2020-07-04";
> +  version="2020-11-02";

The version number should be prefixed with ``unstable-`` and also the file could get some formatting with nixpkgs-fmt.
