From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Sat, 27 Feb 2021 08:55:32 +0000
Message-ID: <114501.rc584092310@nixpkgs.nixlore.dev>
In-Reply-To: <114501.patch.28360094d87a@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev> <114501.patch.28360094d87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#discussion_r584092310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -9,15 +9,19 @@
> [...]
> +, meshio
> +, mpi4py
> +, psutil
> +, openssh
>  }:
>  
>  buildPythonPackage rec {
>    name = "sfepy_${version}";

```suggestion
  pname = "sfepy";
```
