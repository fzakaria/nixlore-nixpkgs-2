From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.morbig: take OCaml dependencies individually
Date: Fri, 14 Apr 2023 11:12:17 +0000
Message-ID: <226131.rc1166706042@nixpkgs.nixlore.dev>
In-Reply-To: <226131.patch.2bd9a064acf5@nixpkgs.nixlore.dev>
References: <226131@nixpkgs.nixlore.dev> <226131.patch.2bd9a064acf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226131#discussion_r1166706042
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/morbig/default.nix b/pkgs/development/ocaml-modules/morbig/default.nix
> @@ -1,4 +1,8 @@
> -{ lib, buildDunePackage, fetchFromGitHub, ocamlPackages }:
> +{ lib, buildDunePackage, fetchFromGitHub
> +
> +## OCaml packages

This comment is not accurate: `buildDunePackage` is also an “OCaml package”.
