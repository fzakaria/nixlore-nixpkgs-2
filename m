From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.24
Date: Wed, 11 Aug 2021 13:48:19 +0000
Message-ID: <131542.rc686849038@nixpkgs.nixlore.dev>
In-Reply-To: <131542.patch.1b209f948dc7@nixpkgs.nixlore.dev>
References: <131542@nixpkgs.nixlore.dev> <131542.patch.1b209f948dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131542#discussion_r686849038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -2,35 +2,37 @@
> [...]
> -    zarith camlp4 yojson pprint
> -    ulex ocaml-migrate-parsetree process ppx_deriving ppx_deriving_yojson ocamlbuild
> +    zarith sedlex_2 ppxlib yojson pprint fileutils process ppx_deriving ppx_deriving_yojson ocamlbuild
>    ];
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
>    preBuild = ''

```suggestion
  postPatch = ''
```
