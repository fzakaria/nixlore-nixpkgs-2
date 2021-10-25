From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:39:44 +0000
Message-ID: <142602.rc735379527@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.75fd86fb25a0@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.75fd86fb25a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735379527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -1,6 +1,6 @@
>  { config, stdenv, lib, fetchurl, pkg-config, zlib, expat, openssl, autoconf
>  , libjpeg, libpng, libtiff, freetype, fontconfig, libpaper, jbig2dec
> -, libiconv, ijs, lcms2, fetchpatch, callPackage
> +, libiconv, ijs, lcms2, fetchpatch, callPackage, bash
>  , cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups ? null
>  , x11Support ? cupsSupport, xlibsWrapper ? null # with CUPS, X11 only adds very little

```suggestion
, cupsSupport ? config.ghostscript.cups or (!stdenv.isDarwin), cups
, x11Support ? cupsSupport, xlibsWrapper # with CUPS, X11 only adds very little
```
