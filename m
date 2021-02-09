From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.8.9 -> 4.8.10
Date: Tue, 09 Feb 2021 22:05:45 +0000
Message-ID: <112551.rc573280442@nixpkgs.nixlore.dev>
In-Reply-To: <112551.patch.5247884859ba@nixpkgs.nixlore.dev>
References: <112551@nixpkgs.nixlore.dev> <112551.patch.5247884859ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112551#discussion_r573280442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -1,9 +1,15 @@
> [...]
>  , javaBindings ? false
>  , ocamlBindings ? false
>  , pythonBindings ? true
>  , jdk ? null
> -, ocaml ? null, findlib ? null, zarith ? null
> +, ocaml ? null
> +, findlib ? null
> +, zarith ? null

```suggestion
, ocaml
, findlib
, zarith
```
