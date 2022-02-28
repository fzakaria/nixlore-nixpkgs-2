From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.2.7 -> 4.2.11
Date: Mon, 28 Feb 2022 10:21:44 +0000
Message-ID: <161240.rc815753866@nixpkgs.nixlore.dev>
In-Reply-To: <161240.rc811467138@nixpkgs.nixlore.dev>
References: <161240@nixpkgs.nixlore.dev> <161240.rc811467138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161240#discussion_r815753866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -1,27 +1,29 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, bzip2, zlib, autoconf, automake, cmake, gnumake, help2man , texinfo, libtool , cppzmq , libarchive, avro-cpp_llvm, boost, jansson, zeromq, openssl , pam, libiodbc, libkrb5, gcc, libcxx, which, catch2, nanodbc_llvm, fmt, nlohmann_json, spdlog }:
>  
>  let
>    avro-cpp=avro-cpp_llvm;
> +  nanodbc=nanodbc_llvm;
>  in
>  let
>    common = import ./common.nix {

It would only work if it would be a mkDerivation I think.
