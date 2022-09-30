From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-jupyter: init at 0.22.0
Date: Fri, 30 Sep 2022 17:59:50 +0000
Message-ID: <193735.rc984831839@nixpkgs.nixlore.dev>
In-Reply-To: <193735.patch.06633e3b9574@nixpkgs.nixlore.dev>
References: <193735@nixpkgs.nixlore.dev> <193735.patch.06633e3b9574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193735#discussion_r984831839
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, mkdocs-material
> +, nbconvert
> +, pygments
> +, pytestCheckHook
> +, pytest-cov
> +, pyyaml
> +, requests
> +, stdlib-list

`stdlib-list` does not seem to be used in this derivation. Please remove unused imports.
