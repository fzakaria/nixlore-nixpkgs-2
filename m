From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarabun-font: init at unstable-2018-08-24
Date: Sun, 20 Aug 2023 10:10:44 +0000
Message-ID: <243694.rc1299349670@nixpkgs.nixlore.dev>
In-Reply-To: <243694.patch.eee12c67f9a9@nixpkgs.nixlore.dev>
References: <243694@nixpkgs.nixlore.dev> <243694.patch.eee12c67f9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243694#discussion_r1299349670
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sarabun/default.nix b/pkgs/data/fonts/sarabun/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sarabun";
> +  version = "unstable-2018-08-24";

As far as I am aware, we're using the date the package is put into nixpkgs rather than the date of the last commit to the github repo... but I might be wrong here :thinking:
