From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Fix publishing graph
Date: Tue, 10 Jan 2023 12:20:12 +0000
Message-ID: <205057.rc1065718685@nixpkgs.nixlore.dev>
In-Reply-To: <205057.patch.7db6808335f5@nixpkgs.nixlore.dev>
References: <205057@nixpkgs.nixlore.dev> <205057.patch.7db6808335f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205057#discussion_r1065718685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -1,5 +1,4 @@
> -{ lib, stdenv, fetchurl, appimageTools, makeWrapper, electron, git }:
> -
> +{ lib, stdenv, fetchurl, appimageTools, appimage-run, ... }:
>  stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, fetchurl, appimageTools, appimage-run }:

stdenv.mkDerivation rec {
```
