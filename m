From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.atdgen:_2.4.1_=E2=86=92_2.9.1?=
Date: Sun, 03 Jul 2022 21:13:26 +0000
Message-ID: <179861.rc912537345@nixpkgs.nixlore.dev>
In-Reply-To: <179861.rc912507534@nixpkgs.nixlore.dev>
References: <179861@nixpkgs.nixlore.dev> <179861.rc912507534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179861#discussion_r912537345
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/atd/default.nix b/pkgs/development/ocaml-modules/atd/default.nix
> @@ -1,14 +1,13 @@
> -{ lib, atdgen-codec-runtime, menhir, easy-format, buildDunePackage, which, re, nixosTests }:
> +{ lib, atdgen-codec-runtime, menhir, easy-format, buildDunePackage, which, re, yojson, nixosTests }:

Fixed. Thanks.
