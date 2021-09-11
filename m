From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 15:43:58 +0000
Message-ID: <136893.rc706627844@nixpkgs.nixlore.dev>
In-Reply-To: <136893.rc706623081@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.rc706623081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706627844
X-GitHub-Login: amaxine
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

1.6 refers to the ABI version.
