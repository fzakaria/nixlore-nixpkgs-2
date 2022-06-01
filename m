From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python310Packages.fsspec: 2022.3.0 -> 2022.5.0, python310Packages.dask: 2022.02.1 -> 2022.05.0
Date: Wed, 01 Jun 2022 16:42:01 +0000
Message-ID: <174098.rc887019127@nixpkgs.nixlore.dev>
In-Reply-To: <174098.rc886187825@nixpkgs.nixlore.dev>
References: <174098@nixpkgs.nixlore.dev> <174098.rc886187825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174098#discussion_r887019127
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
> @@ -1,41 +1,52 @@
> [...]
>  
>    checkInputs = [
>      pytestCheckHook
>      scikitimage
>    ];
>  
> -  pythonImportsCheck = [ "dask_image" ];
> +  prePatch = ''

Addressed in #175774
