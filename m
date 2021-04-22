From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sphinx-material: init at 0.0.32
Date: Thu, 22 Apr 2021 01:26:04 +0000
Message-ID: <120057.rc617998845@nixpkgs.nixlore.dev>
In-Reply-To: <120057.patch.97f82eac3c12@nixpkgs.nixlore.dev>
References: <120057@nixpkgs.nixlore.dev> <120057.patch.97f82eac3c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120057#discussion_r617998845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-material/default.nix b/pkgs/development/python-modules/sphinx-material/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, python-slugify
> +, unidecode
> +, css-html-js-minify
> +, lxml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx_material";

```suggestion
  pname = "sphinx-material";
```
