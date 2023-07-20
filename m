From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.objgraph: 3.5.0 -> 3.6.0
Date: Thu, 20 Jul 2023 06:38:35 +0000
Message-ID: <240527.rc1268998547@nixpkgs.nixlore.dev>
In-Reply-To: <240527.patch.ccbf91600960@nixpkgs.nixlore.dev>
References: <240527@nixpkgs.nixlore.dev> <240527.patch.ccbf91600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240527#discussion_r1268998547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objgraph/default.nix b/pkgs/development/python-modules/objgraph/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "objgraph";
> -  version = "3.5.0";
> +  version = "3.6.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.5" || isPyPy;

```suggestion
  disabled = pythonOlder "3.7" || isPyPy;
```
