From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 8.2.0 -> 8.2.1 and fix build failure
Date: Wed, 31 May 2023 09:24:48 +0000
Message-ID: <235043.rc1211359711@nixpkgs.nixlore.dev>
In-Reply-To: <235043.patch.6897f813ea82@nixpkgs.nixlore.dev>
References: <235043@nixpkgs.nixlore.dev> <235043.patch.6897f813ea82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235043#discussion_r1211359711
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -6,24 +6,33 @@
> [...]
>      readline ffmpeg postgresql blas wxGTK32
>      proj-datumgrid zstd
> +    gdal
> +    geos
> +    netcdf
> +    libmysqlclient
> +    pdal
>    ] ++ lib.optionals stdenv.isDarwin [ libiconv ];

Looks good to me.
