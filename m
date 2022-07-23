From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdo: 1.9.10 -> 2.0.5 and add eccodes dependency for GRIB files
Date: Sat, 23 Jul 2022 19:13:04 +0000
Message-ID: <167743.rc928155796@nixpkgs.nixlore.dev>
In-Reply-To: <167743.patch.c5c8436ed7c7@nixpkgs.nixlore.dev>
References: <167743@nixpkgs.nixlore.dev> <167743.patch.c5c8436ed7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167743#discussion_r928155796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
> @@ -9,19 +9,19 @@
> [...]
> +    url = "https://code.mpimet.mpg.de/attachments/download/26823/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-7e678cOxofDGQtrmvIx2JODFS6vkYQZNxcfaykpbDc4=";
>    };
>  
>   # Configure phase
>   configureFlags = [
> -   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
> +   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}" "--with-eccodes=${eccodes}" ]

```suggestion
    "--with-netcdf=${netcdf}"
    "--with-hdf5=${hdf5}"
    "--with-eccodes=${eccodes}"
  ]
```
