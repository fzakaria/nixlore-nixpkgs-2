From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Thu, 26 Aug 2021 09:35:21 +0000
Message-ID: <135707.rc696462653@nixpkgs.nixlore.dev>
In-Reply-To: <135707.rc696340926@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.rc696340926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696462653
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -1,36 +1,63 @@
> [...]
> 
>    nativeBuildInputs = [ makeWrapper installShellFiles ];
> 
>    buildInputs = with ocamlPackages; [
> -    z3 ocaml findlib batteries menhir menhirLib stdint
> -    zarith camlp4 yojson pprint
> -    ulex ocaml-migrate-parsetree process ppx_deriving ppx_deriving_yojson ocamlbuild
> +    z3

I did not know about this behavior of `with`. Thanks for pointing it out. Nonetheless, I think the current version is more readable since it is less ambiguous.
