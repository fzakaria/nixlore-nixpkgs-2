From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 14:14:09 +0000
Message-ID: <227145.rc1231084920@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1229550741@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1229550741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1231084920
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jax-ml";
> +    repo = "ml_dtypes";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-eqajWUwylIYsS8gzEaCZLLr+1+34LXWhfKBjuwsEhhI=";
> +    fetchSubmodules = true;

No, actually it doesn't work.
This recent patch invalidates your patch:
https://github.com/jax-ml/ml_dtypes/commit/1bfd097e794413b0d465fa34f2eff0f3828ff521

I tried to adapt it but am not able to.
