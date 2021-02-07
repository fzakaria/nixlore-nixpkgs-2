From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:11:31 +0000
Message-ID: <112262.rc571553667@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571553667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "ufl";
> +  inherit (dolfin) version;
> +
> +  src = fetchurl {
> +    url = "https://bitbucket.org/fenics-project/ufl/downloads/ufl-${version}.tar.gz";

Please use fetchFromBitBucket.
