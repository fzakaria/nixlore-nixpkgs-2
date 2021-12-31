From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chex: init at unstable-2021-12-16
Date: Fri, 31 Dec 2021 19:45:21 +0000
Message-ID: <152969.rc777049685@nixpkgs.nixlore.dev>
In-Reply-To: <152969.patch.d16bd9ddb753@nixpkgs.nixlore.dev>
References: <152969@nixpkgs.nixlore.dev> <152969.patch.d16bd9ddb753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152969#discussion_r777049685
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, buildPythonPackage
> +, absl-py
> +, dm-tree
> +, jax
> +, jaxlib
> +, numpy
> +, toolz
> +}:

nit: alphabetize
