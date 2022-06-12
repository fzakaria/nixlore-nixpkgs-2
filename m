From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vqgan-jax: init at unstable-2022-04-20
Date: Sun, 12 Jun 2022 05:53:23 +0000
Message-ID: <177319.rc895111839@nixpkgs.nixlore.dev>
In-Reply-To: <177319.rc895107126@nixpkgs.nixlore.dev>
References: <177319@nixpkgs.nixlore.dev> <177319.rc895107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177319#discussion_r895111839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkInputs = [
> +    pytorch
> +  ];
> +
> +  meta = with lib; {
> +    description = "JAX implementation of VQGAN";
> +    # license unknown: https://github.com/patil-suraj/vqgan-jax/issues/9

In most jurisdictions the lack of a license means that the author has all rights, so it's unfree.
