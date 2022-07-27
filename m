From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Wed, 27 Jul 2022 17:16:10 +0000
Message-ID: <180507.rc931313042@nixpkgs.nixlore.dev>
In-Reply-To: <180507.patch.356ac6d6ae8a@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.patch.356ac6d6ae8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r931313042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scalp/default.nix b/pkgs/applications/science/math/scalp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, stdenv
> +, fetchgit
> +, cmake
> +, withGurobi ? false
> +, gurobi
> +, withCplex ? false
> +, cplex
> +, withLpsolve ? true

```suggestion
, gurobi
, cplex
```
Could we just activate everything by default?
