From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Wed, 23 Mar 2022 01:49:55 +0000
Message-ID: <165324.rc832768281@nixpkgs.nixlore.dev>
In-Reply-To: <165324.patch.699a5dd47085@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev> <165324.patch.699a5dd47085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#discussion_r832768281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -117,6 +93,9 @@ stdenv.mkDerivation rec {
>      description = "GIS software suite used for geospatial data management and analysis, image processing, graphics and maps production, spatial modeling, and visualization";
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [mpickering];
> +    maintainers = with lib.maintainers; [
> +      mpickering
> +      willcohen
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ mpickering willcohen ];
```
