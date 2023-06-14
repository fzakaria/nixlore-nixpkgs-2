From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 14 Jun 2023 12:40:14 +0000
Message-ID: <227145.rc1229550368@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.d24b7320e217@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.d24b7320e217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1229550368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-eqajWUwylIYsS8gzEaCZLLr+1+34LXWhfKBjuwsEhhI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    pybind11

that is only used at build time and should go to nativeBuildInputs https://github.com/search?q=repo%3Ajax-ml%2Fml_dtypes%20pybind11&type=code
