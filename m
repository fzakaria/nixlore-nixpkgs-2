From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml spacetime support
Date: Thu, 13 Aug 2020 09:15:50 +0000
Message-ID: <93347.rc469813535@nixpkgs.nixlore.dev>
In-Reply-To: <93347.rc469283802@nixpkgs.nixlore.dev>
References: <93347@nixpkgs.nixlore.dev> <93347.rc469283802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93347#discussion_r469813535
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -10,15 +10,17 @@ let
> [...]
>  , flambdaSupport ? false
> +, spaceTimeSupport ? false
>  }:
>  
>  assert useX11 -> !stdenv.isAarch32 && !stdenv.isMips;
>  assert aflSupport -> stdenv.lib.versionAtLeast version "4.05";
>  assert flambdaSupport -> stdenv.lib.versionAtLeast version "4.03";
> +assert spaceTimeSupport -> stdenv.lib.versionAtLeast version "4.04";

oh I had forgotten to commit, sorry
