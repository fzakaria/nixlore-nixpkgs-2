From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 02 Nov 2022 11:33:11 +0000
Message-ID: <198805.rc1011612178@nixpkgs.nixlore.dev>
In-Reply-To: <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1011612178
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -194,20 +189,20 @@ stdenv.mkDerivation rec {
> [...]
>      "-DARROW_WITH_ZSTD=ON"
>      "-DARROW_MIMALLOC=ON"
> -    # Parquet options:
> -    "-DARROW_PARQUET=ON"
>      "-DARROW_SUBSTRAIT=ON"
> -    "-DPARQUET_BUILD_EXECUTABLES=ON"
>      "-DARROW_FLIGHT=${if enableFlight then "ON" else "OFF"}"
> -    "-DARROW_FLIGHT_TESTING=${if enableFlight then "ON" else "OFF"}"

This is no longer used in arrow's cmake.
