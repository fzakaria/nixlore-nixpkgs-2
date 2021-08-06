From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Fri, 06 Aug 2021 07:18:16 +0000
Message-ID: <132852.rc684004425@nixpkgs.nixlore.dev>
In-Reply-To: <132852.patch.d8cf42ebe0a7@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev> <132852.patch.d8cf42ebe0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#discussion_r684004425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -7,13 +7,13 @@ with lib;
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "gdal";
> -    rev = "a33784291d19015217ea2604988e53d448e14a07";
> -    sha256 = "sha256-ynCju3chDfYtyrGmUE0n3kkaH2Mpm+/DDHHxCahjhSQ=";
> +    rev = "f7f80b3a86507d623f5a43c6addb13e8408daa5c";
> +    sha256 = "sha256:0832w40a92cl8ydkv0pk7nl1ivhfhbhqbhmpqmdjpi0126jlm2y0";

```suggestion
    rev = "v{version}";
    sha256 = "0832w40a92cl8ydkv0pk7nl1ivhfhbhqbhmpqmdjpi0126jlm2y0";
```
