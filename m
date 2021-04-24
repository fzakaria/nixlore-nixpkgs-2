From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dask-glm: add missing build dependency
Date: Sat, 24 Apr 2021 06:29:30 +0000
Message-ID: <120233.rc619598456@nixpkgs.nixlore.dev>
In-Reply-To: <120233.rc619596896@nixpkgs.nixlore.dev>
References: <120233@nixpkgs.nixlore.dev> <120233.rc619596896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120233#discussion_r619598456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
> @@ -38,6 +39,7 @@ buildPythonPackage rec {
>      scipy
>      six
>      toolz
> +    setuptools-scm

fixed in https://github.com/NixOS/nixpkgs/pull/120318
