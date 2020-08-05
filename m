From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Wed, 05 Aug 2020 14:54:59 +0000
Message-ID: <94693.rc465787978@nixpkgs.nixlore.dev>
In-Reply-To: <94693.rc465459866@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.rc465459866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r465787978
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2733,6 +2733,10 @@ in {
>  
>    dask = callPackage ../development/python-modules/dask { };
>  
> +  dask-gateway = callPackage ../development/python-modules/dask-gateway { };
> +
> +  dask-gateway-server = callPackage ../development/python-modules/dask-gateway-server { };

done
