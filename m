From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 12:29:17 +0000
Message-ID: <92675.rc452180571@nixpkgs.nixlore.dev>
In-Reply-To: <92675.rc452005817@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev> <92675.rc452005817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#discussion_r452180571
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocaml-lsp/default.nix b/pkgs/development/tools/ocaml/ocaml-lsp/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, ocamlPackages }:
> +
> +with ocamlPackages; buildDunePackage rec {

no special reason, at first I tried to use `buildDunePackage` with the default phases, but it didn't work. 
Should I change it to `stdenv.mkDerivation`?
