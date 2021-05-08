From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.sdl2: fix sources sha256
Date: Sat, 08 May 2021 12:10:24 +0000
Message-ID: <122184.rc628743298@nixpkgs.nixlore.dev>
In-Reply-To: <122184.patch.9ad46075a049@nixpkgs.nixlore.dev>
References: <122184@nixpkgs.nixlore.dev> <122184.patch.9ad46075a049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122184#discussion_r628743298
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/sdl2.nix b/pkgs/development/idris-modules/sdl2.nix
> @@ -12,8 +12,11 @@ build-idris-package rec {
>  
>    idrisDeps = [ effects ];
>  
> -  extraBuildInputs = [
> +  nativeBuildInputs = [
>      pkg-config
> +  ]

```suggestion
  ];
```
