From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Wed, 27 Jan 2021 23:59:53 +0000
Message-ID: <100989.rc565724932@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.14b0dfd2fc09@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.14b0dfd2fc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r565724932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --replace 'tornado>=4.4.1,<6.0' 'tornado' \
> +      --replace 'PyHamcrest>=1.9.0,<2.0.0' 'PyHamcrest' \
> +      --replace 'radish-bdd==0.8.6' 'radish-bdd' \
> +      --replace 'mock>=3.0.5,<4.0.0' 'mock' \
> +      --replace 'pytest>=4.6.4,<5.0.0' 'pytest'
> +  '';
> +
> +  nativeBuildInputs = [ pytestrunner ];  # simply to placate requirements

Can you patch this requirement out?
