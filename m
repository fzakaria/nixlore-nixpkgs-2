From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hobbes: unstable-2020-05-19 -> unstable-2021-04-28 with LLVM 11 support
Date: Wed, 26 May 2021 15:15:52 +0000
Message-ID: <124490.rc639827717@nixpkgs.nixlore.dev>
In-Reply-To: <124490.patch.2052f773fa7c@nixpkgs.nixlore.dev>
References: <124490@nixpkgs.nixlore.dev> <124490.patch.2052f773fa7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124490#discussion_r639827717
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -1,29 +1,30 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, llvm_6, ncurses, readline, zlib, libxml2 }:
> +{ lib, stdenv, fetchFromGitHub, cmake, llvm_12, ncurses, python27, readline, zlib, libxml2 }:

so, `python27` is needed for the tests, but it seems that it becomes a dependency... does this mean that a _user_ is going to have to have python? or do we skip checks completely for releases?
