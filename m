From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: add commandLineArgs to package arguments
Date: Fri, 31 Mar 2023 20:15:48 +0000
Message-ID: <224124.rc1154858364@nixpkgs.nixlore.dev>
In-Reply-To: <224124.patch.052d58934700@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev> <224124.patch.052d58934700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124#discussion_r1154858364
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -1,4 +1,4 @@
> -{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd }:
> +{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, commandLineArgs ? "" }:

Please see comment below for the reasoning

```suggestion
{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, commandLineArgs ? [] }:
```
