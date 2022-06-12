From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vqgan-jax: init at unstable-2022-04-20
Date: Sun, 12 Jun 2022 05:34:08 +0000
Message-ID: <177319.rc895110030@nixpkgs.nixlore.dev>
In-Reply-To: <177319.patch.4f1a4628cfd8@nixpkgs.nixlore.dev>
References: <177319@nixpkgs.nixlore.dev> <177319.patch.4f1a4628cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177319#discussion_r895110030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "vqgan-jax";
> +    rev = "1be20eee476e5d35c30e4ec3ed12222018af8ce4";
> +    sha256 = "sha256-OZihAXpE0UsgauQ38XDmAF+lrIgz05uK0ro8SCdVsPc=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    flax
> +    jaxlib

Upstream's setup.py mentions jax, not jaxlib.
