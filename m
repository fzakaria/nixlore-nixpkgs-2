From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dalle-mini: init at 0.1.0
Date: Sun, 12 Jun 2022 16:42:34 +0000
Message-ID: <177315.rc895205331@nixpkgs.nixlore.dev>
In-Reply-To: <177315.patch.a53a77a90ea6@nixpkgs.nixlore.dev>
References: <177315@nixpkgs.nixlore.dev> <177315.patch.a53a77a90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177315#discussion_r895205331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dalle-mini/default.nix b/pkgs/development/python-modules/dalle-mini/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  format = "setuptools";
> +
> +  propagatedBuildInputs = [
> +    einops
> +    emoji
> +    flax
> +    ftfy
> +    jaxlib

```suggestion
    jax
```
according to `setup.cfg`. I wonder why it doesn't complain.
