From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:50:11 +0000
Message-ID: <112262.rc686907238@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686907238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "test/unit/test_fiat.py"
> +  ];
> +
> +  pytestFlagsArray = [ "test/unit/" ];
> +
> +  meta = with lib; {
> +    description = "Automatic generation of arbitrary order instances of the Lagrange elements on lines, triangles, and tetrahedra";
> +    homepage = "https://fenicsproject.org/";

Missing maintainer.
