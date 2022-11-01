From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 16:58:11 +0000
Message-ID: <198805.rc1010669072@nixpkgs.nixlore.dev>
In-Reply-To: <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.patch.2e9e151ae18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010669072
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -181,7 +183,7 @@ stdenv.mkDerivation rec {
>      "-DARROW_IPC=ON"
>      "-DARROW_JEMALLOC=${if enableJemalloc then "ON" else "OFF"}"
>      "-DARROW_JSON=ON"
> -    "-DARROW_PLASMA=ON"
> +    "-DARROW_PLASMA=OFF"

I assume, "OFF" is the default.
```suggestion
```
