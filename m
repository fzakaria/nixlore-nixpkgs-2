From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python310Packages.fsspec: 2022.3.0 -> 2022.5.0, python310Packages.dask: 2022.02.1 -> 2022.05.0
Date: Tue, 31 May 2022 22:51:34 +0000
Message-ID: <174098.rc886187643@nixpkgs.nixlore.dev>
In-Reply-To: <174098.patch.2c703c097fa1@nixpkgs.nixlore.dev>
References: <174098@nixpkgs.nixlore.dev> <174098.patch.2c703c097fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174098#discussion_r886187643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -41,48 +44,60 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
>      pytest-rerunfailures
>      pytest-xdist
> +    scipy
>    ];
>  
> -  dontUseSetuptoolsCheck = true;
> +  #dontUseSetuptoolsCheck = true;

Whats up with this?
