From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bls12-381: 3.0.0 -> 4.0.0
Date: Tue, 18 Oct 2022 05:18:04 +0000
Message-ID: <196399.rc997727565@nixpkgs.nixlore.dev>
In-Reply-To: <196399.patch.89a079764e19@nixpkgs.nixlore.dev>
References: <196399@nixpkgs.nixlore.dev> <196399.patch.89a079764e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196399#discussion_r997727565
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
> @@ -1,21 +1,17 @@
> -{ lib, buildDunePackage, fetchFromGitLab, ff-sig, zarith
> -, zarith_stubs_js, integers_stubs_js, integers, hex
> -, ff-pbt, bisect_ppx, alcotest
> -}:
> +{ lib, buildDunePackage, fetchFromGitLab, ocaml

The `ocaml` argument is not needed, is it?
