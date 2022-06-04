From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.alsa, ocamlPackages.gstreamer, ocamlPackages.portaudio, ocamlPackages.pulseaudio: init
Date: Sat, 04 Jun 2022 21:27:21 +0000
Message-ID: <176142.rc889617388@nixpkgs.nixlore.dev>
In-Reply-To: <176142.rc889495297@nixpkgs.nixlore.dev>
References: <176142@nixpkgs.nixlore.dev> <176142.rc889495297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176142#discussion_r889617388
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, alsa-lib }:
> +
> +buildDunePackage rec {
> +  pname = "alsa";
> +  version = "0.3.0";
> +
> +  minimumOCamlVersion = "4.02";

Done
