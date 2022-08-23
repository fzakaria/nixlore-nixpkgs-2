From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 17:25:24 +0000
Message-ID: <183051.rc952926349@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc952904491@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc952904491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r952926349
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -17,97 +17,96 @@
> [...]
> +      homepage = "https://github.com/google/jax";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ samuela ];
> +    };
>    };
> -}
> +in
> +jax

Edit: I'm guessing that this is necessary for `passthru.tests`... I would still much prefer to break the dependency cycle at the etils level since that package is much, much smaller than JAX.
