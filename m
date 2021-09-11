From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 14:59:20 +0000
Message-ID: <136893.rc706623081@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.1a4fcbe2956c@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.1a4fcbe2956c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706623081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atkmm/1.6.nix b/pkgs/development/libraries/atkmm/1.6.nix
> @@ -1,19 +1,19 @@
> -{ lib, stdenv, fetchurl, atk, glibmm, pkg-config, gnome }:
> +{ lib, stdenv, fetchurl, atk, glibmm_2_4, pkg-config, gnome, meson, ninja, python3 }:
>  
>  stdenv.mkDerivation rec {
>    pname = "atkmm";
> -  version = "2.28.0";
> +  version = "2.28.2";

Why is 2.28 in the 1.6 file?
