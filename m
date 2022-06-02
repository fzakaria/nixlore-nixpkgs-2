From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 1.29.2 -> 2.6.0
Date: Thu, 02 Jun 2022 09:57:07 +0000
Message-ID: <175843.rc887780999@nixpkgs.nixlore.dev>
In-Reply-To: <175843.patch.7fbf75031327@nixpkgs.nixlore.dev>
References: <175843@nixpkgs.nixlore.dev> <175843.patch.7fbf75031327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175843#discussion_r887780999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -494,7 +494,7 @@ with pkgs;
>  
>    nix-prefetch-docker = callPackage ../build-support/docker/nix-prefetch-docker.nix { };
>  
> -  docker-compose = python3Packages.callPackage ../applications/virtualization/docker-compose {};
> +  docker-compose = pkgs.callPackage ../applications/virtualization/docker-compose {};

```suggestion
  docker-compose = callPackage ../applications/virtualization/docker-compose {};
```
