From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Fri, 07 Aug 2020 16:06:29 +0000
Message-ID: <94849.rc467132703@nixpkgs.nixlore.dev>
In-Reply-To: <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev> <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#discussion_r467132703
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,26 +1,42 @@
> -{ stdenv, lib, fetchurl, fetchFromGitHub, fetchpatch, fixDarwinDylibNames, autoconf, boost
> -, brotli, cmake, flatbuffers, gflags, glog, gtest, lz4, perl
> -, python3, rapidjson, snappy, thrift, which, zlib, zstd
> +{ stdenv, lib, fetchurl, fetchFromGitHub, fetchpatch, fixDarwinDylibNames
> +, autoconf, boost, brotli, cmake, flatbuffers, gflags, glog, gtest, lz4
> +, perl , python3, rapidjson, snappy, thrift, utf8proc, which, zlib, zstd

```suggestion
, perl, python3, rapidjson, snappy, thrift, utf8proc, which, zlib, zstd
```
