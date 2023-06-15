From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 13:33:02 +0000
Message-ID: <227145.rc1231024564@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1229550741@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1229550741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1231024564
X-GitHub-Login: mcwitt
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

I think it is possible to use nixpkgs eigen with the appropriate patching (see https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1589514671; example: https://github.com/mcwitt/timemachine-flake/blob/0260b5877ec588401204ea4024e03b4d2293a4d9/packages/ml-dtypes.nix#L33-L37)
