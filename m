From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swifter: 0.304
Date: Sat, 28 Nov 2020 05:53:00 +0000
Message-ID: <90046.rc531912804@nixpkgs.nixlore.dev>
In-Reply-To: <90046.patch.8393a259bba2@nixpkgs.nixlore.dev>
References: <90046@nixpkgs.nixlore.dev> <90046.patch.8393a259bba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90046#discussion_r531912804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swifter/default.nix b/pkgs/development/python-modules/swifter/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, nose,
> +  pandas, psutil, dask, tqdm, ipywidgets, numba, bleach, parso, distributed }:
> +buildPythonPackage rec {

```suggestion
  pandas, psutil, dask, tqdm, ipywidgets, numba, bleach, parso, distributed }:

buildPythonPackage rec {
```
