From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable: fix cross compilation
Date: Thu, 10 Aug 2023 10:11:54 +0000
Message-ID: <248236.rc1289891542@nixpkgs.nixlore.dev>
In-Reply-To: <248236.rc1289400141@nixpkgs.nixlore.dev>
References: <248236@nixpkgs.nixlore.dev> <248236.rc1289400141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248236#discussion_r1289891542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
> @@ -1,4 +1,4 @@
> -{ lib, fetchFromGitHub, makeRustPlatform, rustc, cargo, installShellFiles, stdenv }:
> +{ lib, buildPackages, fetchFromGitHub, makeRustPlatform, installShellFiles, stdenv }:

They are not reordered, I've added buildPackages and removed the now unused rustc and cargo.
