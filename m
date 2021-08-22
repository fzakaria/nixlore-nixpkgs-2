From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Sun, 22 Aug 2021 20:44:03 +0000
Message-ID: <134894.rc693554542@nixpkgs.nixlore.dev>
In-Reply-To: <134894.rc692865021@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev> <134894.rc692865021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894#discussion_r693554542
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # >>> import jax.numpy as jnp
> +  # >>> jnp.array([1, 2, 3])
> +  # Segmentation fault: 11
> +
> +  # Test suite has loads of segfaults.
> +  doCheck = false;
> +  checkInputs = [ pytest ];
> +  checkPhase = "pytest tests/";

Done in the latest version.
