From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 22:10:58 +0000
Message-ID: <116301.rc593969045@nixpkgs.nixlore.dev>
In-Reply-To: <116301.patch.326a589064be@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev> <116301.patch.326a589064be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#discussion_r593969045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, libtool
>  , bzip2, zlib, libX11, libXext, libXt, fontconfig, freetype, ghostscript, libjpeg, djvulibre
>  , lcms2, openexr, libpng, librsvg, libtiff, libxml2, openjpeg, libwebp, libheif
> -, ApplicationServices
> +, ApplicationServices, x11Support ? true

```suggestion
, ApplicationServices
, x11Support ? true
```
