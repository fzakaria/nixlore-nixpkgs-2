From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Sat, 07 May 2022 20:08:03 +0000
Message-ID: <171991.rc867390209@nixpkgs.nixlore.dev>
In-Reply-To: <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r867390209
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -1,4 +1,15 @@
> -{ stdenv, lib, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, qtbase
> +, wrapQtAppsHook
> +, waylandSupport ? true, wayland, wayland-protocols, qtwayland

doesn't have to be an option
