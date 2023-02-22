From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bqplot: init at 0.12.36
Date: Wed, 22 Feb 2023 03:14:17 +0000
Message-ID: <217583.rc1113782986@nixpkgs.nixlore.dev>
In-Reply-To: <217583.patch.4d20bfa277c9@nixpkgs.nixlore.dev>
References: <217583@nixpkgs.nixlore.dev> <217583.patch.4d20bfa277c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217583#discussion_r1113782986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqscales/default.nix b/pkgs/development/python-modules/bqscales/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-C+/GLpqYpePngbn5W0MwvpdmVgFZF7aGHyKMgO5XM90=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    jupyter-packaging

```suggestion
    jupyterlab
```
