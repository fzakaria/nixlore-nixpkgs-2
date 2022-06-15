From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.7 -> 0.1.8
Date: Wed, 15 Jun 2022 00:44:48 +0000
Message-ID: <177661.rc897428570@nixpkgs.nixlore.dev>
In-Reply-To: <177661.patch.6b0f4f603c16@nixpkgs.nixlore.dev>
References: <177661@nixpkgs.nixlore.dev> <177661.patch.6b0f4f603c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177661#discussion_r897428570
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -1,5 +1,6 @@
> -{ stdenv, coreutils, lib, installShellFiles, zlib, autoPatchelfHook, fetchurl, callPackage }:
> +{ stdenv, coreutils, lib, installShellFiles, zlib, autoPatchelfHook, fetchurl, makeWrapper, callPackage, jre }:

Being a bit pedantic, what about putting one input per line?
