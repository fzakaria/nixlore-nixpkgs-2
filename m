From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:14:18 +0000
Message-ID: <112262.rc571554160@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571554160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  doCheck = false; # Tries to orte_ess_init and call ssh to localhost
> +
> +  meta = {
> +    description = "Python bindings for the DOLFIN FEM compiler";
> +    homepage = "https://fenicsproject.org/";
> +    platforms = lib.platforms.all;

```suggestion
```

Set by buildPythonPackage.
