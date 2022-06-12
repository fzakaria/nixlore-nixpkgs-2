From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vqgan-jax: init at unstable-2022-04-20
Date: Sun, 12 Jun 2022 05:44:46 +0000
Message-ID: <177319.rc895111130@nixpkgs.nixlore.dev>
In-Reply-To: <177319.rc895107126@nixpkgs.nixlore.dev>
References: <177319@nixpkgs.nixlore.dev> <177319.rc895107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177319#discussion_r895111130
X-GitHub-Login: r-burns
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

Is this actually correct? The package is not necessarily unfree. It just doesn't have a license. I think leaving out the license is more accurate to reflect that.
