From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:16:41 +0000
Message-ID: <208483.rc1059694061@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059694061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
> @@ -0,0 +1,78 @@
> [...]
> +, cacert, ca-bundle, ivory-header                        # codegen
> +, curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb      # libs
> +, murmur3, openssl, softfloat3                           #
> +, urcrypt, zlib                                          #
> +, doCheck                ? true                          # opts
> +, enableParallelBuilding ? true
> +, dontStrip              ? true
> +, urbit-src }:

```suggestion
{ lib, stdenv, coreutils, pkg-config
, cacert, ca-bundle, ivory-header
, curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb
, murmur3, openssl, softfloat3
, urcrypt, zlib
, urbit-src
}:
```
