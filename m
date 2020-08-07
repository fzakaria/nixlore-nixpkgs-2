From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Fri, 07 Aug 2020 18:12:56 +0000
Message-ID: <94693.rc467195615@nixpkgs.nixlore.dev>
In-Reply-To: <94693.rc466111731@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.rc466111731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r467195615
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    dask
> +    distributed
> +  ];
> +
> +  # tests not included with sdist and requires cluster for testing
> +  doCheck = false;

since tests required a running slurm cluster/yarn/etc.
