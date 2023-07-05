From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Wed, 05 Jul 2023 15:28:54 +0000
Message-ID: <227229.rc1253283882@nixpkgs.nixlore.dev>
In-Reply-To: <227229.rc1247174172@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.rc1247174172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1253283882
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
> @@ -0,0 +1,63 @@
> +{ lib, fetchurl, ocaml-ng, version }:
> +
> +# The ocamlformat package have been split into two in version 0.25.1:
> +# one for the library and one for the executable.
> +# Both have the same sources and very similar dependencies.
> +
> +with ocaml-ng.ocamlPackages;

I opened a PR: https://github.com/NixOS/nixpkgs/pull/241708
