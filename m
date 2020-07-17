From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ounit(2):_2.2.2_=E2=86=92_2.2.3?=
Date: Fri, 17 Jul 2020 19:00:08 +0000
Message-ID: <93016.rc456621725@nixpkgs.nixlore.dev>
In-Reply-To: <93016.patch.bfb03af7c6c6@nixpkgs.nixlore.dev>
References: <93016@nixpkgs.nixlore.dev> <93016.patch.bfb03af7c6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93016#discussion_r456621725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ounit2/default.nix b/pkgs/development/ocaml-modules/ounit2/default.nix
> @@ -1,14 +1,14 @@
>  { lib, buildDunePackage, fetchurl, stdlib-shims }:
>  
>  buildDunePackage rec {
> -  minimumOCamlVersion = "4.02.3";
> +  minimumOCamlVersion = "4.04";

This change “removes” many packages: nixpkgs-review lists 92 of them. Is it an issue?
