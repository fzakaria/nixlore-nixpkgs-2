From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sat, 01 May 2021 22:39:29 +0000
Message-ID: <111641.rc624575805@nixpkgs.nixlore.dev>
In-Reply-To: <111641.rc576613873@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.rc576613873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624575805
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

Thanks for packaging it, @romildo. I've been thinking of trying to use Nix for OCaml instead of my current method of mixing it with an OPAM flow. It's great to keep adding as many libraries as possible to both.
