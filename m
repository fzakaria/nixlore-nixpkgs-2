From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Thu, 21 Oct 2021 20:15:53 +0000
Message-ID: <141794.rc734014967@nixpkgs.nixlore.dev>
In-Reply-To: <141794.patch.aa7fb0931346@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.patch.aa7fb0931346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734014967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -17,8 +17,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
>    readline ffmpeg_3 makeWrapper wxGTK30 netcdf geos postgresql libmysqlclient blas
> -  libLAS proj-datumgrid ]
> -    ++ (with python2Packages; [ python python-dateutil wxPython30 numpy ]);
> +  libLAS proj-datumgrid ];
> +    # FIXME: Needs to be migrated to Python 3:

The package needs to be updated probably.
