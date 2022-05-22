From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0.21.0 and Cmdliner 1.1.1
Date: Sun, 22 May 2022 18:58:54 +0000
Message-ID: <170297.rc878911915@nixpkgs.nixlore.dev>
In-Reply-To: <170297.rc875785285@nixpkgs.nixlore.dev>
References: <170297@nixpkgs.nixlore.dev> <170297.rc875785285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170297#discussion_r878911915
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/1_1.nix b/pkgs/development/ocaml-modules/cmdliner/1_1.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg, result }:
> +
> +assert (lib.versionAtLeast ocaml.version "4.08");

Done, thanks.
