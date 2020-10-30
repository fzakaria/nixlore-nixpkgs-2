From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] fhs-userenv-bubblewrap: Support ld.so.conf/cache
Date: Fri, 30 Oct 2020 21:43:31 +0000
Message-ID: <102178.rc515395967@nixpkgs.nixlore.dev>
In-Reply-To: <102178.patch.6a917e8c8d64@nixpkgs.nixlore.dev>
References: <102178@nixpkgs.nixlore.dev> <102178.patch.6a917e8c8d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102178#discussion_r515395967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -1,4 +1,4 @@
> -{ callPackage, runCommandLocal, writeShellScriptBin, stdenv, coreutils, bubblewrap }:
> +{ callPackage, runCommandLocal, writeShellScriptBin, stdenv, pkgs, coreutils, bubblewrap }:

Please don't include pkgs but glibc.
