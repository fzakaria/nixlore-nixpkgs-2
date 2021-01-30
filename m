From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal_2: 2.4.0 -> 2.4.4, fixing CVE-2019-17546
Date: Sat, 30 Jan 2021 20:04:07 +0000
Message-ID: <111339.rc567308262@nixpkgs.nixlore.dev>
In-Reply-To: <111339.patch.c0ff0a1e3c00@nixpkgs.nixlore.dev>
References: <111339@nixpkgs.nixlore.dev> <111339.patch.c0ff0a1e3c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111339#discussion_r567308262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/2.4.nix b/pkgs/development/libraries/gdal/2.4.nix
> @@ -9,22 +9,13 @@ with lib;
> [...]
>    src = fetchurl {
>      url = "https://download.osgeo.org/gdal/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "09qgy36z0jc9w05373m4n0vm4j54almdzql6z9p9zr9pdp61syf3";
> +    sha256 = "1n6w0m2603q9cldlz0wyscp75ci561dipc36jqbf3mjmylybv0x3";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
