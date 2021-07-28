From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Python: further migrate packages from 2 to 3
Date: Wed, 28 Jul 2021 12:03:26 +0000
Message-ID: <131719.rc678235844@nixpkgs.nixlore.dev>
In-Reply-To: <131719.rc678226743@nixpkgs.nixlore.dev>
References: <131719@nixpkgs.nixlore.dev> <131719.rc678226743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131719#discussion_r678235844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchzip
>  , boost, cairo, freetype, gdal, harfbuzz, icu, libjpeg, libpng, libtiff
> -, libwebp, libxml2, proj, python, sqlite, zlib
> +, libwebp, libxml2, proj, python3, python ? python3, sqlite, zlib

oh, maybe we should add a comment for this. I am probably not the last one who stumbles upon this.
