From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Sun, 26 Feb 2023 23:40:19 +0000
Message-ID: <215176.rc1118175131@nixpkgs.nixlore.dev>
In-Reply-To: <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev> <215176.patch.3698eb68a7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#discussion_r1118175131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/dicts-ru.nix b/pkgs/development/python-modules/pymorphy3/dicts-ru.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2.4.417150.4580142";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
> +  };
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```
