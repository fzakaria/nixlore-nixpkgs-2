From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 12:30:22 +0000
Message-ID: <92675.rc452181209@nixpkgs.nixlore.dev>
In-Reply-To: <92675.rc452007771@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev> <92675.rc452007771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#discussion_r452181209
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocaml-lsp/default.nix b/pkgs/development/tools/ocaml/ocaml-lsp/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, ocamlPackages }:
> +
> +with ocamlPackages; buildDunePackage rec {

I haven't tested thoroughly with different OCaml versions, but IIUC it may depend on the Ocaml version
