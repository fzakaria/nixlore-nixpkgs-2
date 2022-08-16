From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Tue, 16 Aug 2022 09:44:56 +0000
Message-ID: <186564.rc946558337@nixpkgs.nixlore.dev>
In-Reply-To: <186564.rc945696040@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.rc945696040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r946558337
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite
> -  readline ffmpeg makeWrapper netcdf geos postgresql libmysqlclient blas
> +  readline ffmpeg netcdf geos postgresql libmysqlclient blas
>    libLAS proj-datumgrid zstd wrapGAppsHook ]
>      ++ lib.optionals stdenv.isLinux [ cairo pdal wxGTK31 ]
>      ++ lib.optional stdenv.isDarwin wxmac

the fails to apply lol

Leaving it for the maintainers @mpickering @willcohen
