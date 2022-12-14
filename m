From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.awkward: 1.10.2 -> 2.0.0
Date: Wed, 14 Dec 2022 06:02:21 +0000
Message-ID: <205965.rc1048052072@nixpkgs.nixlore.dev>
In-Reply-To: <205965.patch.02ba62f8f37e@nixpkgs.nixlore.dev>
References: <205965@nixpkgs.nixlore.dev> <205965.patch.02ba62f8f37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205965#discussion_r1048052072
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cmake
> +    pybind11
> +    scikit-build-core
> +  ] ++ scikit-build-core.optional-dependencies.pyproject;
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    typing-extensions

According to [this line](https://github.com/scikit-hep/awkward/blob/main/awkward-cpp/pyproject.toml#L12), only `numpy` is needed.
