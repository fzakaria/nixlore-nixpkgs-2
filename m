From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veikk-linux-driver: init at 2.0
Date: Sat, 05 Jun 2021 22:56:54 +0000
Message-ID: <125856.rc646045682@nixpkgs.nixlore.dev>
In-Reply-To: <125856.patch.0d8626cb5710@nixpkgs.nixlore.dev>
References: <125856@nixpkgs.nixlore.dev> <125856.patch.0d8626cb5710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125856#discussion_r646045682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20783,6 +20783,8 @@ in
>  
>      v86d = callPackage ../os-specific/linux/v86d { };
>  
> +    veikk-linux-driver = callPackage ../os-specific/linux/veikk/driver {  };

```suggestion
    veikk-linux-driver = callPackage ../os-specific/linux/veikk/driver { };
```
