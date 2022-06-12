From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vqgan-jax: init at unstable-2022-04-20
Date: Sun, 12 Jun 2022 05:33:01 +0000
Message-ID: <177319.rc895107813@nixpkgs.nixlore.dev>
In-Reply-To: <177319.patch.4f1a4628cfd8@nixpkgs.nixlore.dev>
References: <177319@nixpkgs.nixlore.dev> <177319.patch.4f1a4628cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177319#discussion_r895107813
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    flax
> +    jaxlib
> +    transformers
> +  ];
> +
> +  checkInputs = [
> +    pytorch

Either add `pytestCheckHook` or specify `checkPhase`.
