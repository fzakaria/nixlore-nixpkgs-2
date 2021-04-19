From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Mon, 19 Apr 2021 00:17:22 +0000
Message-ID: <119819.rc615481219@nixpkgs.nixlore.dev>
In-Reply-To: <119819.patch.a059c6fd8e4b@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.patch.a059c6fd8e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r615481219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -5,6 +5,7 @@
>  , dask
>  , numpy, toolz # dask[array]
>  , multipledispatch
> +, setuptools_scm

```suggestion
, setuptools-scm
```
