From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 19 Apr 2023 21:48:22 +0000
Message-ID: <227145.rc1171886466@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.d24b7320e217@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.d24b7320e217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1171886466
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ml-dtypes";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jax-ml";
> +    repo = "ml_dtypes";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
