From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xrandr: 1.5.0 -> 1.5.1
Date: Tue, 24 Nov 2020 04:14:37 +0000
Message-ID: <104056.rc529190835@nixpkgs.nixlore.dev>
In-Reply-To: <104056.rc528929276@nixpkgs.nixlore.dev>
References: <104056@nixpkgs.nixlore.dev> <104056.rc528929276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104056#discussion_r529190835
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2744,11 +2744,11 @@ lib.makeScope newScope (self: with self; {
> [...]
>    xrandr = callPackage ({ stdenv, pkgconfig, fetchurl, libX11, xorgproto, libXrandr, libXrender }: stdenv.mkDerivation {
> -    name = "xrandr-1.5.0";
> +    name = "xrandr-1.5.1";
>      builder = ./builder.sh;
>      src = fetchurl {
> -      url = "mirror://xorg/individual/app/xrandr-1.5.0.tar.bz2";
> -      sha256 = "1kaih7rmzxr1vp5a5zzjhm5x7dn9mckya088sqqw026pskhx9ky1";
> +      url = "mirror://xorg/individual/app/xrandr-1.5.1.tar.xz";

>\# THIS IS A GENERATED FILE.  DO NOT EDIT!

Can be changed here, but not relevant to this pull request: https://github.com/NixOS/nixpkgs/blob/90bc70bbd2a1164f1dd98946f6732ac971fca102/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl#L308
