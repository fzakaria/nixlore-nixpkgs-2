From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Sun, 08 Aug 2021 03:20:59 +0000
Message-ID: <132852.rc684707346@nixpkgs.nixlore.dev>
In-Reply-To: <132852.patch.d8cf42ebe0a7@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev> <132852.patch.d8cf42ebe0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#discussion_r684707346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -7,13 +7,13 @@ with lib;
> [...]
> +  version = "3.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "gdal";
> -    rev = "a33784291d19015217ea2604988e53d448e14a07";
> -    sha256 = "sha256-ynCju3chDfYtyrGmUE0n3kkaH2Mpm+/DDHHxCahjhSQ=";
> +    rev = "v{version}";

```suggestion
    rev = "v${version}";
```
