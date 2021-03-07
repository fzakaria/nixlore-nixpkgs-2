From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 16:51:50 +0000
Message-ID: <114449.rc589057372@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc588961921@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc588961921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589057372
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/smug-gerbil.nix b/pkgs/development/compilers/gerbil/smug-gerbil.nix
> @@ -1,21 +1,16 @@
> -{ pkgs, lib, fetchFromGitHub, gerbil-unstable, gerbil-support, gambit-support }:
> -
> -gerbil-support.gerbilPackage {
> +{ lib, fetchFromGitHub, ... }:
> +{

Nah, the `...` is necessary, because I always call with plenty of arguments from `prePackage-defaults`. Not sure how best to do things otherwise.
