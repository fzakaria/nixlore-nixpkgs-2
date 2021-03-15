From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 19.07.1 -> 21.03
Date: Mon, 15 Mar 2021 12:48:27 +0000
Message-ID: <116395.rc594304950@nixpkgs.nixlore.dev>
In-Reply-To: <116395.patch.578ad6809d83@nixpkgs.nixlore.dev>
References: <116395@nixpkgs.nixlore.dev> <116395.patch.578ad6809d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116395#discussion_r594304950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -1,31 +1,52 @@
> [...]
>  To use aditional parts libraries
>  set the variable LEOCAD_LIB=/path/to/libs/ or use option -l /path/to/libs/
>  */
>  
> -{ lib, stdenv, fetchFromGitHub, qt4, qmake4Hook, zlib }:
> +let
> +  parts = fetchurl {
> +    url = "https://www.ldraw.org/library/updates/complete.zip";

```suggestion
    url = "https://web.archive.org/web/20190715142541/https://www.ldraw.org/library/updates/complete.zip";
```
