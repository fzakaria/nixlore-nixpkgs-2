From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 17 Nov 2022 22:57:28 +0000
Message-ID: <200554.rc1025818855@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025813066@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025813066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025818855
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -1,29 +1,26 @@
> -{ pkgs, stdenv, lib, fetchFromGitHub, makeBinaryWrapper, makeDesktopItem, copyDesktopItems, nodejs, electron, python3, ... }:
> +{ lib, buildNpmPackage, fetchFromGitHub, makeBinaryWrapper, makeDesktopItem, copyDesktopItems, electron, python3, ... }:

Oh yeah we don't, thanks! I'll remove it when I'm next at my computer
