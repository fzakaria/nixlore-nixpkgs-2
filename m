From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.atsim_potentials: Unbreak package
Date: Thu, 18 Aug 2022 20:55:49 +0000
Message-ID: <186084.rc949593963@nixpkgs.nixlore.dev>
In-Reply-To: <186084.patch.77c71e63291b@nixpkgs.nixlore.dev>
References: <186084@nixpkgs.nixlore.dev> <186084.patch.77c71e63291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186084#discussion_r949593963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atsim_potentials/default.nix b/pkgs/development/python-modules/atsim_potentials/default.nix
> @@ -1,49 +1,62 @@
> [...]
> +, cexprtk
> +, deepdiff
> +, sympy
>  }:
>  
>  buildPythonPackage rec {
>    version = "0.4.0";
>    pname = "atsim.potentials";

```suggestion
  pname = "atsim-potentials";
  version = "0.4.0";
```
