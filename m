From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-jupyter: init at 0.22.0
Date: Fri, 30 Sep 2022 18:02:31 +0000
Message-ID: <193735.rc984834442@nixpkgs.nixlore.dev>
In-Reply-To: <193735.patch.06633e3b9574@nixpkgs.nixlore.dev>
References: <193735@nixpkgs.nixlore.dev> <193735.patch.06633e3b9574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193735#discussion_r984834442
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-WFzGm+pMufr2iYExl43JqbIlCR7UtghPWrZWUqXhIYU=";
> +  };
> +
> +  postPatch = ''
> +  substituteInPlace mkdocs_jupyter/tests/test_base_usage.py \

There is a missing indentation (maybe running `nixpkgs-fmt` on this file might fix this issue).
```suggestion
    substituteInPlace mkdocs_jupyter/tests/test_base_usage.py \
```
