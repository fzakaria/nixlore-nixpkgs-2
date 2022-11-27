From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenet: build01480 -> build01494
Date: Sun, 27 Nov 2022 23:15:54 +0000
Message-ID: <200101.rc1033027832@nixpkgs.nixlore.dev>
In-Reply-To: <200101.patch.d190c70591b8@nixpkgs.nixlore.dev>
References: <200101@nixpkgs.nixlore.dev> <200101.patch.d190c70591b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200101#discussion_r1033027832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -1,72 +1,64 @@
> -{ lib, stdenv, fetchurl, fetchFromGitHub, ant, jdk, bash, coreutils, substituteAll }:
> +{ lib, stdenv, fetchurl, jdk, bash, coreutils, substituteAll }:
>  
>  let
> +  version = "build01494";

We should maybe strip the build prefix
