From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 18:32:37 +0000
Message-ID: <188280.rc955294807@nixpkgs.nixlore.dev>
In-Reply-To: <188280.patch.ee51f569cc06@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.patch.ee51f569cc06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955294807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10324,6 +10326,8 @@ in {
>  
>    sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree { };
>  
> +  sphinx_mdinclude = callPackage ../development/python-modules/sphinx_mdinclude { };

```suggestion
  sphinx-mdinclude = callPackage ../development/python-modules/sphinx-mdinclude { };
```
New package names get normalized according to the docs.
