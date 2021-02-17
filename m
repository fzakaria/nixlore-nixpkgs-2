From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Wed, 17 Feb 2021 00:58:38 +0000
Message-ID: <113314.rc577247368@nixpkgs.nixlore.dev>
In-Reply-To: <113314.patch.7e084ddffe68@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.patch.7e084ddffe68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r577247368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchurl, qt4, pkg-config, boost, expat, cairo, python2Packages,
>    cmake, flex, bison, pango, librsvg, librevenge, libxml2, libcdr, libzip,
>    poppler, imagemagick, openexr, ffmpeg_3, opencolorio, openimageio,
> -  qmake4Hook, libpng, libGL, lndir }:
> +  qmake4Hook, libpng, libGL, lndir, libraw, openjpeg_2, libwebp, fetchgit }:

```suggestion
  qmake4Hook, libpng, libGL, lndir, libraw, openjpeg, libwebp, fetchgit }:
```
