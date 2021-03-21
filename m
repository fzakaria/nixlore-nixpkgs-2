From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME 40 fixups
Date: Sun, 21 Mar 2021 15:59:40 +0000
Message-ID: <117115.rc598300547@nixpkgs.nixlore.dev>
In-Reply-To: <117115.rc598300315@nixpkgs.nixlore.dev>
References: <117115@nixpkgs.nixlore.dev> <117115.rc598300315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117115#discussion_r598300547
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atkmm/default.nix b/pkgs/development/libraries/atkmm/default.nix
> @@ -1,19 +1,19 @@
> -{ lib, stdenv, fetchurl, atk, glibmm, pkg-config, gnome3 }:
> +{ lib, stdenv, fetchurl, atk, glibmm, pkg-config, meson, ninja, python3, gnome3 }:
>  
>  stdenv.mkDerivation rec {
>    pname = "atkmm";
> -  version = "2.36.0";
> +  version = "2.28.1";

Ah, I see now.  I was looking just in commit messages first.
