From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 04 May 2023 21:24:10 +0000
Message-ID: <179752.rc1185533140@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.842704c7cf14@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.842704c7cf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1185533140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +, netcdf
> +, cfitsio
> +, libcerf
> +, cantor
> +, zlib
> +, lz4
> +, readstat
> +# , liborigin # vendored

```suggestion
```
if we don't devendor it, this can also be removed
