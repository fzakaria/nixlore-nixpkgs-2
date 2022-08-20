From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sphinx-argparse: Fix tests
Date: Sat, 20 Aug 2022 23:27:07 +0000
Message-ID: <187400.rc950757896@nixpkgs.nixlore.dev>
In-Reply-To: <187400.patch.d58252c4fcca@nixpkgs.nixlore.dev>
References: <187400@nixpkgs.nixlore.dev> <187400.patch.d58252c4fcca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187400#discussion_r950757896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-argparse/default.nix b/pkgs/development/python-modules/sphinx-argparse/default.nix
> @@ -14,19 +14,27 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [
> -    pytest
> -  ];
> -
> -  checkPhase = "py.test";
> +  postPatch = ''
> +    # Fix tests for python-3.10 and add 3.10 to CI matrix

```suggestion
    # Fix tests for python-3.10 and add 3.10 to CI matrix
```
