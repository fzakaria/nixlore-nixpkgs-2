From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.awkward: 1.10.2 -> 2.0.0
Date: Wed, 14 Dec 2022 21:35:31 +0000
Message-ID: <205965.rc1048993803@nixpkgs.nixlore.dev>
In-Reply-To: <205965.patch.a0b0a4ac2982@nixpkgs.nixlore.dev>
References: <205965@nixpkgs.nixlore.dev> <205965.patch.a0b0a4ac2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205965#discussion_r1048993803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    pytestCheckHook
> +  ] ++ passthru.optional-dependencies.pyproject;
> +
> +  disabledTestPaths = [
> +    "tests/test_pyproject_pep517.py"
> +    "tests/test_pyproject_pep518.py"
> +    "tests/test_setuptools_pep517.py"
> +    "tests/test_setuptools_pep518.py"

Why are those disabled? We should add a short comment.
