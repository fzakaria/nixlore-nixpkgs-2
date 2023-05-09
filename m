From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: enable fortran and netcdf support
Date: Tue, 09 May 2023 10:42:08 +0000
Message-ID: <230845.rc1188470136@nixpkgs.nixlore.dev>
In-Reply-To: <230845.patch.4a33d3980cb7@nixpkgs.nixlore.dev>
References: <230845@nixpkgs.nixlore.dev> <230845.patch.4a33d3980cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230845#discussion_r1188470136
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -50,15 +52,16 @@ stdenv.mkDerivation rec {
> [...]
>      libjpeg
>      zlib
>    ]
>    ++ lib.optional javaSupport jdk
>    ++ lib.optional szipSupport szip
> -  ++ lib.optional uselibtirpc libtirpc;
> +  ++ lib.optional uselibtirpc libtirpc
> +  ;

```suggestion
  ++ lib.optional uselibtirpc libtirpc;
```
