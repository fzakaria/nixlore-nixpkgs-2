From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 10:10:31 +0000
Message-ID: <108562.rc559130104@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558592133@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558592133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559130104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +    doctest = callPackage ../development/octave-modules/doctest { };
> +
> +    econometrics = callPackage ../development/octave-modules/econometrics { };
> +
> +    fem-fenics = callPackage ../development/octave-modules/fem-fenics {
> +      # I am still not super sure about this
> +      dolfin = python.pkgs.fenics;

We can copy the header files out of the package into a lib if you like but I am not at all familiar with octave.
