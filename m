From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvorbis: 1.3.6 -> 1.3.7 [20.09]
Date: Fri, 06 Nov 2020 04:49:37 +0000
Message-ID: <102989.rc518521715@nixpkgs.nixlore.dev>
In-Reply-To: <102989.patch.3abda935ced6@nixpkgs.nixlore.dev>
References: <102989@nixpkgs.nixlore.dev> <102989.patch.3abda935ced6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102989#discussion_r518521715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
> @@ -1,28 +1,15 @@
> -{ stdenv, fetchurl, libogg, pkgconfig, fetchpatch }:
> +{ stdenv, fetchurl, libogg, pkgconfig }:
>  
>  stdenv.mkDerivation rec {
> -  name = "libvorbis-1.3.6";
> +  name = "libvorbis-1.3.7";

what about pname and version?
