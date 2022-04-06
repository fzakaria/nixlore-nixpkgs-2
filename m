From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gen_js_api: init at 1.0.9
Date: Wed, 06 Apr 2022 06:35:05 +0000
Message-ID: <167477.rc843515527@nixpkgs.nixlore.dev>
In-Reply-To: <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
References: <167477@nixpkgs.nixlore.dev> <167477.patch.84ef1732bd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167477#discussion_r843515527
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gen_js_api/ojs.nix b/pkgs/development/ocaml-modules/gen_js_api/ojs.nix
> @@ -0,0 +1,26 @@
> +{ buildDunePackage
> +, lib
> +, ocaml
> +, ppxlib
> +, gen_js_api
> +, fetchFromGitHub
> +, js_of_ocaml-compiler
> +}:

It seems that a few arguments are not used: ocaml, ppxlib, fetchFromGitHub
