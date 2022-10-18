From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bls12-381: 3.0.0 -> 4.0.0
Date: Tue, 18 Oct 2022 06:08:12 +0000
Message-ID: <196399.rc997754058@nixpkgs.nixlore.dev>
In-Reply-To: <196399.rc997727565@nixpkgs.nixlore.dev>
References: <196399@nixpkgs.nixlore.dev> <196399.rc997727565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196399#discussion_r997754058
X-GitHub-Login: ulrikstrid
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

It's the platform thing again :see_no_evil: fixed
