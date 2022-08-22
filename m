From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Mon, 22 Aug 2022 03:18:11 +0000
Message-ID: <172194.rc950980878@nixpkgs.nixlore.dev>
In-Reply-To: <172194.rc950789690@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.rc950789690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950980878
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api }:

Oh crap. I misread the diff as you adding the `ocaml` parameter.
