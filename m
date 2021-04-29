From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] natron: 2.3.15 -> 2.4.0
Date: Thu, 29 Apr 2021 23:03:14 +0000
Message-ID: <121212.rc623456580@nixpkgs.nixlore.dev>
In-Reply-To: <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev> <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212#discussion_r623456580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -1,21 +1,21 @@
>  { lib, stdenv, fetchurl, qt4, pkg-config, boost, expat, cairo, python2Packages,
>    cmake, flex, bison, pango, librsvg, librevenge, libxml2, libcdr, libzip,
> -  poppler, imagemagick, openexr, ffmpeg_3, opencolorio, openimageio,
> +  poppler, imagemagick, openexr, ffmpeg_4, opencolorio, openimageio,

```suggestion
  poppler, imagemagick, openexr, ffmpeg, opencolorio, openimageio,
```
