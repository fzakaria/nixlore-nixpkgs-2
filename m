From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 16:21:48 +0000
Message-ID: <127522.rc654957970@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.de8a4f1741bb@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.de8a4f1741bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654957970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17511,7 +17513,9 @@ in
>  
>    openldap = callPackage ../development/libraries/openldap { };
>  
> -  opencolorio = callPackage ../development/libraries/opencolorio { };
> +  opencolorio1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
> +  opencolorio2 = callPackage ../development/libraries/opencolorio { };
> +  opencolorio = opencolorio1;

```suggestion
  opencolorio = callPackage ../development/libraries/opencolorio { };
  opencolorio_1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
```
