From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scikits-odes: Mark as broken
Date: Sat, 20 Aug 2022 23:32:54 +0000
Message-ID: <187397.rc950761085@nixpkgs.nixlore.dev>
In-Reply-To: <187397.patch.c2a2282689e0@nixpkgs.nixlore.dev>
References: <187397@nixpkgs.nixlore.dev> <187397.patch.c2a2282689e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187397#discussion_r950761085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
> @@ -2,10 +2,7 @@
> [...]
>  , fetchPypi
>  , cython
> -, enum34
>  , gfortran
> -, isPy27
> -, isPy3k
>  , numpy
>  , pytest

```suggestion
, pytestCheckHook
```
