From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 08:09:44 +0000
Message-ID: <122687.rc635009412@nixpkgs.nixlore.dev>
In-Reply-To: <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.patch.cb2891b8c887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r635009412
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -61,15 +61,27 @@ buildPythonPackage rec {
>    LC_ALL="en_US.UTF-8";
>  
>    preBuild = ''
> -    export SKLEARN_BUILD_PARALLEL=$NIX_BUILD_CORES
> +    export SKLEARN_BUILD_PARALLEL=1

```suggestion
    export SKLEARN_BUILD_PARALLEL=$NIX_BUILD_CORES
```
