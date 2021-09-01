From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Wed, 01 Sep 2021 11:59:59 +0000
Message-ID: <134894.rc700144254@nixpkgs.nixlore.dev>
In-Reply-To: <134894.patch.6f44416cf265@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev> <134894.patch.6f44416cf265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894#discussion_r700144254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, jaxlib, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jax";
> +  version = "0.2.19";
> +
> +  # Fetching from pypi doesn't allow us to run the test suite. See https://discourse.nixos.org/t/pythonremovetestsdir-hook-being-run-before-checkphase/14612/3.

We don't need the comment. It is very common to do such things for the python ecosystem.
