From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: Make full SDK available
Date: Sat, 22 Jun 2024 18:52:21 +0000
Message-ID: <260566.rc1649769532@nixpkgs.nixlore.dev>
In-Reply-To: <260566.rc1421501289@nixpkgs.nixlore.dev>
References: <260566@nixpkgs.nixlore.dev> <260566.rc1421501289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260566#discussion_r1649769532
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -1,4 +1,5 @@
> -{ lib, stdenv, fetchFromGitHub, cmake }:
> +{ lib, stdenv, fetchFromGitHub, cmake
> +, minimal ? false, }:

Choosing each submodule might create a combinatorial explosion of possible hashes.
