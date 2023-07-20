From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.objgraph: 3.5.0 -> 3.6.0
Date: Thu, 20 Jul 2023 06:44:07 +0000
Message-ID: <240527.rc1269002965@nixpkgs.nixlore.dev>
In-Reply-To: <240527.patch.9b5dc4c95f2f@nixpkgs.nixlore.dev>
References: <240527@nixpkgs.nixlore.dev> <240527.patch.9b5dc4c95f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240527#discussion_r1269002965
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
> @@ -1,41 +1,40 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "jaraco-abode";
> -  version = "5.0.1";
> +  version = "5.1.0";
> +  format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
