From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teyjus: 2.1 -> unstable-2019-07-26
Date: Mon, 09 Jan 2023 19:32:45 +0000
Message-ID: <209920.rc1065032255@nixpkgs.nixlore.dev>
In-Reply-To: <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
References: <209920@nixpkgs.nixlore.dev> <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209920#discussion_r1065032255
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
> @@ -1,22 +1,33 @@
> -{ lib, stdenv, fetchFromGitHub, omake, ocaml, flex, bison }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, omake, ocaml, flex, bison }:

`fetchpatch` is no longer needed if we bump to an unstable release instead of just grabbing the relevant commits as patches.
