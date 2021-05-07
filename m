From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Fri, 07 May 2021 21:36:16 +0000
Message-ID: <122101.rc628546428@nixpkgs.nixlore.dev>
In-Reply-To: <122101.patch.be6c797eb79b@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev> <122101.patch.be6c797eb79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#discussion_r628546428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
> @@ -2,12 +2,12 @@
>  , buildPythonPackage
>  , fetchPypi
>  , dask
> -, numpy, toolz # dask[array]
> +, numpy
> +, toolz # dask[array]

```suggestion
```
They are both in dask's `propagatedBuildInputs`.
