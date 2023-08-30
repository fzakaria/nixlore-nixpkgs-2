From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.earlybird:_1.1.0_=E2=86=92_1.2.1?=
Date: Wed, 30 Aug 2023 03:23:06 +0000
Message-ID: <252206.rc1309583760@nixpkgs.nixlore.dev>
In-Reply-To: <252206.patch.fc2432bbcfcc@nixpkgs.nixlore.dev>
References: <252206@nixpkgs.nixlore.dev> <252206.patch.fc2432bbcfcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252206#discussion_r1309583760
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/earlybird/default.nix b/pkgs/development/ocaml-modules/earlybird/default.nix
> @@ -1,30 +1,27 @@
> [...]
> +    hash = "sha256-p29uTdx8+mZKXUL+ng/FzpKuhnykEe8Sy968Wa/KUn4=";
>    };
>  
>    nativeBuildInputs = [ menhir ];
>  
> -  buildInputs = [ cmdliner dap fmt iter logs lru lwt_ppx lwt_react menhirLib path_glob ppx_deriving_yojson ];
> +  buildInputs = [ cmdliner dap fmt iter logs lru lwt_ppx lwt_react menhirLib path_glob
> +    ppx_deriving_yojson ppx_optcomp

This is some wild spacing. Any reason to not just newline per input?
