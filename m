From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-gateway: init at 0.8.0
Date: Thu, 06 Aug 2020 02:40:22 +0000
Message-ID: <94693.rc466111814@nixpkgs.nixlore.dev>
In-Reply-To: <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
References: <94693@nixpkgs.nixlore.dev> <94693.patch.799ec5e9dd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94693#discussion_r466111814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  # tests not included with sdist and requires cluster for testing
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A client library for interacting with a dask-gateway server";
> +    homepage = https://gateway.dask.org/;

rfc 45
```suggestion
    homepage = "https://gateway.dask.org/";
```
