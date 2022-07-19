From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-elpi 1.14.0 -> 1.15.1
Date: Tue, 19 Jul 2022 09:15:34 +0000
Message-ID: <182066.rc924260942@nixpkgs.nixlore.dev>
In-Reply-To: <182066.patch.119437c042ef@nixpkgs.nixlore.dev>
References: <182066@nixpkgs.nixlore.dev> <182066.patch.119437c042ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182066#discussion_r924260942
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -2,15 +2,17 @@
> [...]
>  , menhir, menhirLib
> +, atdgen
>  , stdlib-shims
>  , re, perl, ncurses
>  , ppxlib, ppx_deriving
>  , ppxlib_0_15, ppx_deriving_0_15
>  , coqPackages
> -, version ? if lib.versionAtLeast ocaml.version "4.07" then "1.15.2" else "1.14.1"

`atd` is not available in nixpkgs for OCaml 4.07. So it might make sense to leave 1.15.2 as the default version of `elpi` for that version of OCaml.
