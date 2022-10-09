From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xorg.libXaw3d removal
Date: Sun, 09 Oct 2022 16:51:09 +0000
Message-ID: <195254.rc990812086@nixpkgs.nixlore.dev>
In-Reply-To: <195254.rc990810834@nixpkgs.nixlore.dev>
References: <195254@nixpkgs.nixlore.dev> <195254.rc990810834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195254#discussion_r990812086
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -935,22 +935,6 @@ lib.makeScope newScope (self: with self; {
>      meta.platforms = lib.platforms.unix;
>    }) {};
>  
> -  # THIS IS A GENERATED FILE.  DO NOT EDIT!
> -  libXaw3d = callPackage ({ stdenv, pkg-config, fetchurl, libX11, libXext, libXmu, libXpm, xorgproto, libXt }: stdenv.mkDerivation {

It is generated from `pkgs/servers/x11/xorg/tarballs.list`. I generated this file from it.
