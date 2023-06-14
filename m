From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:09:03 +0000
Message-ID: <237648.rc1230054789@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229534531@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229534531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230054789
X-GitHub-Login: samuela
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

I made an attempt at this but was not able to manage it. Happy to update if someone can figure out how to make it happen!
