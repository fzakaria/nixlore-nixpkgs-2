From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Fri, 30 Apr 2021 12:55:50 +0000
Message-ID: <120525.rc623855396@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r623855396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,21 +1,18 @@
> [...]
> -      ''
> -        patchelf --set-rpath $out/lib \
> -          $out/lib/python2.7/site-packages/gurobipy/gurobipy.so
> -        patchelf --add-needed libaes75.so \
> -          $out/lib/python2.7/site-packages/gurobipy/gurobipy.so
> -      '';
> -  }
> +python.pkgs.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
