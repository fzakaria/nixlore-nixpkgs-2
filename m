From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] idevicerestore: Add darwin build support.
Date: Wed, 02 Dec 2020 19:32:23 +0000
Message-ID: <105722.rc534428501@nixpkgs.nixlore.dev>
In-Reply-To: <105722.patch.7319dc20c941@nixpkgs.nixlore.dev>
References: <105722@nixpkgs.nixlore.dev> <105722.patch.7319dc20c941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105722#discussion_r534428501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4750,7 +4750,10 @@ in
>  
>    ifuse = callPackage ../tools/filesystems/ifuse { };
>    ideviceinstaller = callPackage ../tools/misc/ideviceinstaller { };
> -  idevicerestore = callPackage ../tools/misc/idevicerestore { };
> +  idevicerestore = callPackage ../tools/misc/idevicerestore {
> +    inherit (darwin) IOKit;
> +  };
> +

```suggestion
```
