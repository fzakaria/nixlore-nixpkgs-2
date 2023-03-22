From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.13.1 -> 1.14.0 and optional ROCm support
Date: Wed, 22 Mar 2023 08:48:41 +0000
Message-ID: <221347.rc1144416309@nixpkgs.nixlore.dev>
In-Reply-To: <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
References: <221347@nixpkgs.nixlore.dev> <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221347#discussion_r1144416309
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -1,7 +1,9 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen
> -, numactl, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen, numactl

Please remove the `fetchpatch`. It is not used anymore.
```suggestion
{ lib, stdenv, fetchFromGitHub, autoreconfHook, doxygen, numactl
```
