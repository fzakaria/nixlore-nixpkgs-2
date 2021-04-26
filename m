From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 26 Apr 2021 00:42:07 +0000
Message-ID: <120525.rc619909230@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r619909230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,21 +1,19 @@
> [...]
>  python.pkgs.buildPythonPackage
>    { pname = "gurobipy";
> -    version = "7.5.2";
> +    version = "9.1.2";
>      src = fetchurl
> -      { url = "http://packages.gurobi.com/7.5/gurobi7.5.2_linux64.tar.gz";
> -        sha256 = "13i1dl22lnmg7z9mb48zl3hy1qnpwdpr0zl2aizda0qnb7my5rnj";
> +      { url = "http://packages.gurobi.com/9.1/gurobi9.1.2_linux64.tar.gz";

```suggestion
      { url = "https://packages.gurobi.com/9.1/gurobi9.1.2_linux64.tar.gz";
```

Please substitute the version.
