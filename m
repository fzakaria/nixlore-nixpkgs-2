From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Sat, 19 Aug 2023 22:54:55 +0000
Message-ID: <250261.rc1299276656@nixpkgs.nixlore.dev>
In-Reply-To: <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev> <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261#discussion_r1299276656
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -1,12 +1,14 @@
> [...]
> +, absl-py
>  , numpy
> +, pybind11
>  , pytestCheckHook
> -, absl-py
> +, setuptools
> +, wheel
>  }:

Please order the inputs by order of appearance (except for `lib` to set first).
