From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Wed, 23 Jun 2021 09:46:48 +0000
Message-ID: <126703.rc656935886@nixpkgs.nixlore.dev>
In-Reply-To: <126703.patch.a084fbc3ac9a@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev> <126703.patch.a084fbc3ac9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#discussion_r656935886
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/frama-c/default.nix b/pkgs/development/tools/analysis/frama-c/default.nix
> @@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = with ocamlPackages; [
>      ncurses ocaml findlib ltl2ba ocamlgraph yojson menhirLib camlzip
> -    lablgtk coq graphviz zarith apron why3 mlgmpidl doxygen
> +    lablgtk coq graphviz stdlib-shims zarith apron why3 mlgmpidl doxygen

This one is not needed.
