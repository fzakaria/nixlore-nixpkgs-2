From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.2.7 -> 4.2.11
Date: Mon, 21 Feb 2022 22:56:40 +0000
Message-ID: <161240.rc811467649@nixpkgs.nixlore.dev>
In-Reply-To: <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
References: <161240@nixpkgs.nixlore.dev> <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161240#discussion_r811467649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ lib, stdenv, bzip2, zlib, autoconf, automake, cmake, gnumake, help2man , texinfo, libtool , cppzmq , libarchive, avro-cpp, boost, jansson, zeromq, openssl, pam, libiodbc, libkrb5, gcc, libcxx, which, catch2, nanodbc, fmt, nlohmann_json, spdlog }:
>  
>  # Common attributes of irods packages
>  
>  {
>    nativeBuildInputs = [ autoconf automake cmake gnumake help2man texinfo which gcc ];
> -  buildInputs = [ bzip2 zlib libtool cppzmq libarchive avro-cpp jansson zeromq openssl pam libiodbc libkrb5 boost libcxx catch2 ];
> +  buildInputs = [ bzip2 zlib libtool cppzmq libarchive avro-cpp jansson zeromq openssl pam libiodbc libkrb5 boost libcxx catch2 nanodbc fmt nlohmann_json spdlog ];

```suggestion
  buildInputs = [
    bzip2 zlib libtool cppzmq libarchive avro-cpp jansson zeromq openssl pam libiodbc libkrb5 boost
    libcxx catch2 nanodbc fmt nlohmann_json spdlog
  ];
```
