From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 09:57:58 +0000
Message-ID: <240982.rc1249400984@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.e5319b3512dc@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.e5319b3512dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249400984
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/jool/cli.nix b/pkgs/os-specific/linux/jool/cli.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkg-config, libnl, iptables }:
> +{ lib, stdenv, fetchFromGitHub, nixosTests
> +, autoreconfHook, pkg-config, libnl, iptables
> +}:

We might as well expand all arguments into their own line, as this wrapping is arbitrary and arguably not very easy to "scan" with regard to context and sorting.
