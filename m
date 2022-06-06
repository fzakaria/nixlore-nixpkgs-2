From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mm: init at 0.8.1
Date: Mon, 06 Jun 2022 07:31:53 +0000
Message-ID: <176486.rc889894559@nixpkgs.nixlore.dev>
In-Reply-To: <176486.patch.8fe42ba08c88@nixpkgs.nixlore.dev>
References: <176486@nixpkgs.nixlore.dev> <176486.patch.8fe42ba08c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176486#discussion_r889894559
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ao/default.nix b/pkgs/development/ocaml-modules/ao/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, libao }:
> +
> +buildDunePackage rec {
> +  pname = "ao";
> +  version = "0.2.4";
> +
> +  minimalOCamlVersion = "2.0";

This line is surprising…
