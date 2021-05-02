From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sun, 02 May 2021 10:50:18 +0000
Message-ID: <111641.rc624673820@nixpkgs.nixlore.dev>
In-Reply-To: <111641.rc624640392@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.rc624640392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624673820
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, ppxlib
> +}:
> +
> +buildDunePackage rec {
> +  pname = "ppx_deriving_cmdliner";
> +  version = "0.6.0";
> +
> +  minimumOCamlVersion = "4.05";

Done.
