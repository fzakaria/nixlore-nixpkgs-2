From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Mon, 31 Oct 2022 16:42:35 +0000
Message-ID: <198805.rc1009635348@nixpkgs.nixlore.dev>
In-Reply-To: <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1009635348
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -164,7 +166,7 @@ stdenv.mkDerivation rec {
>      "-DARROW_BUILD_SHARED=${if enableShared then "ON" else "OFF"}"
>      "-DARROW_BUILD_STATIC=${if enableShared then "OFF" else "ON"}"
>      "-DARROW_BUILD_TESTS=ON"
> -    "-DARROW_BUILD_INTEGRATION=ON"
> +    "-DARROW_BUILD_INTEGRATION=OFF"

Need to turn this back on.
