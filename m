From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:49:59 +0000
Message-ID: <112262.rc686907086@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686907086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pybind11
> +  ];
> +
> +  doCheck = false; # Tries to orte_ess_init and call ssh to localhost
> +
> +  meta = with lib; {
> +    description = "Python bindings for the DOLFIN FEM compiler";
> +    homepage = "https://fenicsproject.org/";

Missing maintainer.
