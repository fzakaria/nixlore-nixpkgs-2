From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: etc
Date: Mon, 08 Mar 2021 18:04:49 +0000
Message-ID: <115417.rc589635468@nixpkgs.nixlore.dev>
In-Reply-To: <115417.patch.8e255a6388da@nixpkgs.nixlore.dev>
References: <115417@nixpkgs.nixlore.dev> <115417.patch.8e255a6388da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115417#discussion_r589635468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -55,27 +55,47 @@ let
> [...]
> +            htmldoc_template =
> +              fetchzip {
> +                url = "https://github.com/math-comp/math-comp.github.io/archive/doc-1.12.0.zip";
> +                sha256 = "0y1352ha2yy6k2dl375sb1r68r1qi9dyyy7dyzj5lp9hxhhq69x8";
> +              };
> +            postBuild = ''
> +              cp -rf _build_doc/* .
> +              rm -rf _build_doc

```suggestion
              rm -r _build_doc
```
