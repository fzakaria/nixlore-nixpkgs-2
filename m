From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mm: init at 0.8.1
Date: Mon, 06 Jun 2022 08:19:52 +0000
Message-ID: <176486.rc889925989@nixpkgs.nixlore.dev>
In-Reply-To: <176486.rc889894559@nixpkgs.nixlore.dev>
References: <176486@nixpkgs.nixlore.dev> <176486.rc889894559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176486#discussion_r889925989
X-GitHub-Login: D4ndellion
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

I agree, can't figure out why I marked it as such I might have misread dune >= 2.0 as ocaml >= 2.0
