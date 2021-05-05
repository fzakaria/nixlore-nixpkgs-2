From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] Disnix update
Date: Wed, 05 May 2021 21:06:24 +0000
Message-ID: <121831.rc626897158@nixpkgs.nixlore.dev>
In-Reply-To: <121831.patch.07397c9fab59@nixpkgs.nixlore.dev>
References: <121831@nixpkgs.nixlore.dev> <121831.patch.07397c9fab59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121831#discussion_r626897158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/disnixos/default.nix b/pkgs/tools/package-management/disnix/disnixos/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl, dysnomia, disnix, socat, pkgconfig, getopt }:
>  
>  stdenv.mkDerivation {
> -  name = "disnixos-0.9";
> +  name = "disnixos-0.9.1";

This should be converted to pname at some point and the version number below should be substituted.
