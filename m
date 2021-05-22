From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sat, 22 May 2021 15:16:24 +0000
Message-ID: <112262.rc637415679@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r637415679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, ffc
> +, dolfin
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fenics";
> +  inherit (dolfin) version;
> +  disabled = isPy27;

```suggestion
```

python 2 packages got split off.
