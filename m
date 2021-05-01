From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sat, 01 May 2021 21:54:04 +0000
Message-ID: <111641.rc624571078@nixpkgs.nixlore.dev>
In-Reply-To: <111641.rc576613873@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.rc576613873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624571078
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, ppxlib
> +}:
> +
> +buildDunePackage rec {
> +  pname = "ppx_deriving_cmdliner";
> +  version = "0.5.1";
> +
> +  minimumOCamlVersion = "4.03";

As of today, ppx_deriving_cmdliner has switched to ppxlib and thus requires at least OCaml 4.05. See release [v0.6.0](https://github.com/hammerlab/ppx_deriving_cmdliner/releases/tag/v0.6.0).
