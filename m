From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Tue, 31 Jan 2023 10:53:17 +0000
Message-ID: <213397.rc1091760722@nixpkgs.nixlore.dev>
In-Reply-To: <213397@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1091760722
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/coq-lsp/default.nix b/pkgs/development/tools/language-servers/coq-lsp/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchurl, fetchFromGitHub, makeBinaryWrapper, ocamlPackages, coqPackages }:
> +
> +ocamlPackages.buildDunePackage rec {
> +  pname = "coq-lsp";
> +  version = "0.1.3+v8.16";

`+v8.16` refers to the Coq version right? Shouldn't this package inherit Coq version from attributes like `coqPackages_8_16` instead?
