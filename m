From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Wed, 05 Aug 2020 04:07:27 +0000
Message-ID: <94693.rc465459744@nixpkgs.nixlore.dev>
In-Reply-To: <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r465459744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, aiohttp
> +, dask
> +, distributed
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dask-gateway";
> +  # update dask-gateway lock step with dask-gateway-server

there should be a similar comment in the other package
