From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Fri, 23 Jul 2021 16:46:48 +0000
Message-ID: <129950.rc675700672@nixpkgs.nixlore.dev>
In-Reply-To: <129950.patch.a7fe887c538a@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev> <129950.patch.a7fe887c538a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#discussion_r675700672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15692,7 +15692,9 @@ in
>  
>    gwenhywfar = callPackage ../development/libraries/aqbanking/gwenhywfar.nix { };
>  
> -  hamlib = callPackage ../development/libraries/hamlib { };
> +  hamlib = hamlib_3;
> +  hamlib_3 = callPackage ../development/libraries/hamlib { };
> +  hamlib_4 = callPackage ../development/libraries/hamlib/4.2.nix { };

```suggestion
  hamlib_4 = callPackage ../development/libraries/hamlib/4.nix { };
```
