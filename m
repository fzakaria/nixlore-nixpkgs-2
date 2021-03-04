From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 11:43:05 +0000
Message-ID: <115051.rc587400719@nixpkgs.nixlore.dev>
In-Reply-To: <115051.patch.77d59d21d5d4@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev> <115051.patch.77d59d21d5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#discussion_r587400719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimv/default.nix b/pkgs/tools/misc/vimv/default.nix
> @@ -1,24 +1,27 @@
> -{ lib, stdenv, bash, fetchFromGitHub }:
> -stdenv.mkDerivation {
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation {

When should stdenvNoCC be used?
