From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter: init at 0.20.0
Date: Wed, 27 Jul 2022 21:53:46 +0000
Message-ID: <183083.rc931612637@nixpkgs.nixlore.dev>
In-Reply-To: <183083.patch.a833e50c8d9b@nixpkgs.nixlore.dev>
References: <183083@nixpkgs.nixlore.dev> <183083.patch.a833e50c8d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183083#discussion_r931612637
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchPypi {
> +    pname = "tree_sitter";
> +    inherit version;
> +    sha256 = "sha256-GUD2S+HoycPA40oiWPHkwyQgdTTVse78WrKWCp2Y9mg=";
> +  };
> +
> +  meta = with lib;{
> +    homepage = "https://pypi.org/project/tree-sitter";

I would be better to specify what's provided on the PyPI package page.
```suggestion
    homepage = "https://github.com/tree-sitter/py-tree-sitter";
```
