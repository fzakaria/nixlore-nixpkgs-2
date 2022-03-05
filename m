From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:36:33 +0000
Message-ID: <162624.rc820135432@nixpkgs.nixlore.dev>
In-Reply-To: <162624.r900999795@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.r900999795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820135432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material-extensions/default.nix b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    markdown
> +  ];
> +

Add `pythonImportsCheck` to test whether the resulting package can be imported.
