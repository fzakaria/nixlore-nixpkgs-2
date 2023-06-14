From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 12:30:36 +0000
Message-ID: <237648.rc1229534531@nixpkgs.nixlore.dev>
In-Reply-To: <237648.patch.b9adc9380e0c@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.patch.b9adc9380e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1229534531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "jax-ml";
> +    repo = "ml_dtypes";
> +    rev = "refs/tags/v${version}";
> +    # ml-dtypes has eigen pinned as a submodule. My efforts to use nixpkgs's eigen have thus far failed :/
> +    fetchSubmodules = true;

Can we link our eigen source?
