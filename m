From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 16:24:29 +0000
Message-ID: <115197.rc588439722@nixpkgs.nixlore.dev>
In-Reply-To: <115197.patch.79ea3ccbc8e3@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.patch.79ea3ccbc8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588439722
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -1,6 +1,4 @@
> -{
> -  lib, fetchFromGitHub, makeDesktopItem, prusa-slicer
> -}:
> +{ stdenv, lib, fetchFromGitHub, makeDesktopItem, prusa-slicer }:

```suggestion
{ lib, fetchFromGitHub, makeDesktopItem, prusa-slicer }:
```
Redundant `stdenv`
