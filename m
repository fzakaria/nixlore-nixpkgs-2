From: "chz101" <chz101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: add commandLineArgs to package arguments
Date: Fri, 31 Mar 2023 20:21:21 +0000
Message-ID: <224124.rc1154864206@nixpkgs.nixlore.dev>
In-Reply-To: <224124.rc1154858364@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev> <224124.rc1154858364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124#discussion_r1154864206
X-GitHub-Login: chz101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -1,4 +1,4 @@
> -{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd }:
> +{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, commandLineArgs ? "" }:

Oh I didn't realize there was a plural version. That would actually work a lot better. Thanks!
