From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.libX11:_1.7.2_=E2=86=92_1.8.1?=
Date: Tue, 30 Aug 2022 15:49:36 +0000
Message-ID: <187454.rc958654265@nixpkgs.nixlore.dev>
In-Reply-To: <187454.rc958367118@nixpkgs.nixlore.dev>
References: <187454@nixpkgs.nixlore.dev> <187454.rc958367118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187454#discussion_r958654265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -858,11 +858,11 @@ lib.makeScope newScope (self: with self; {
>    # THIS IS A GENERATED FILE.  DO NOT EDIT!
>    libX11 = callPackage ({ stdenv, pkg-config, fetchurl, xorgproto, libxcb, xtrans }: stdenv.mkDerivation {
>      pname = "libX11";
> -    version = "1.7.2";
> +    version = "1.8.1";
>      builder = ./builder.sh;
>      src = fetchurl {
>        url = "mirror://xorg/individual/lib/libX11-1.7.2.tar.bz2";

We should get rid of the generator now that katamari tarballs are not a thing.
