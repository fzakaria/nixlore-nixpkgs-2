From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.13.1 -> 1.14.0 and optional ROCm support
Date: Tue, 21 Mar 2023 17:00:37 +0000
Message-ID: <221347.rc1143726625@nixpkgs.nixlore.dev>
In-Reply-To: <221347.rc1137999172@nixpkgs.nixlore.dev>
References: <221347@nixpkgs.nixlore.dev> <221347.rc1137999172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221347#discussion_r1143726625
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -1,7 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen
> -, numactl, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen, numactl
> +, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin, pkgconfig

Sorry, I committed too quickly from the github interface without verifying. I just made a force push from my local repository to fix that.
