From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim, neovimUtils, neovim-qt: drop python2 support
Date: Sat, 01 May 2021 00:36:52 +0000
Message-ID: <121339.rc624329734@nixpkgs.nixlore.dev>
In-Reply-To: <121339.patch.d603efb0c946@nixpkgs.nixlore.dev>
References: <121339@nixpkgs.nixlore.dev> <121339.patch.d603efb0c946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121339#discussion_r624329734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -1,5 +1,4 @@
> -{ lib, stdenv, mkDerivation, fetchFromGitHub, cmake, doxygen, makeWrapper
> -, msgpack, neovim, pythonPackages, qtbase, neovim-qt-unwrapped }:
> +{ stdenv, makeWrapper, neovim, neovim-qt-unwrapped }:

Drive-by cleanup of inputs, not used since 3a25004f2b33b64b9292d923b1a6257b517157a7.
