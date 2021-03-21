From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME 40 fixups
Date: Sun, 21 Mar 2021 17:10:05 +0000
Message-ID: <117115.rc598309354@nixpkgs.nixlore.dev>
In-Reply-To: <117115.rc598300315@nixpkgs.nixlore.dev>
References: <117115@nixpkgs.nixlore.dev> <117115.rc598300315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117115#discussion_r598309354
X-GitHub-Login: amaxine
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

Yeah, 2.36.0 introduces a new ABI, afaict we don't need to introduce it at all yet for 40.
