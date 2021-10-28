From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Thu, 28 Oct 2021 22:47:24 +0000
Message-ID: <137707.rc738824587@nixpkgs.nixlore.dev>
In-Reply-To: <137707.rc737784087@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.rc737784087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r738824587
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,11 +1,9 @@
> -{ stdenv, lib, fetchurl, fetchFromGitHub, fixDarwinDylibNames
> -, autoconf, boost, brotli, cmake, flatbuffers, gflags, glog, gtest, lz4
> -, perl, python3, rapidjson, re2, snappy, thrift, utf8proc, which, xsimd
> -, zlib, zstd
> -, enableShared ? !stdenv.hostPlatform.isStatic
> -}:
> +{ callPackage, fetchurl, fetchFromGitHub, ... } @ args:

Turns out that this was a necessarily ellipsis as well: https://github.com/NixOS/nixpkgs/runs/4039700665?check_suite_focus=true
