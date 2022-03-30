From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Wed, 30 Mar 2022 14:00:15 +0000
Message-ID: <165322.rc838580687@nixpkgs.nixlore.dev>
In-Reply-To: <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev> <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#discussion_r838580687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -1,22 +1,33 @@
> [...]
>      url = "https://download.osgeo.org/geos/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-fmMFB9ysncB1ZdJJom8GoVyfWwxS3SkSmg49OB1+OCo=";
> +    sha256 = "sha256-ULvFmaw4a0wrOWLcxBHwBAph8gSq7066ciXs3Qz0VxU=";
>    };
>  
> +  nativeBuildInputs = [ cmake ];
> +
>    enableParallelBuilding = true;

```suggestion
```
already set by cmake
