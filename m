From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sun, 18 Jun 2023 01:44:06 +0000
Message-ID: <238266.rc1233172390@nixpkgs.nixlore.dev>
In-Reply-To: <238266.rc1233083770@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.rc1233083770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233172390
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/lldb/default.nix b/pkgs/development/compilers/llvm/16/lldb/default.nix
> @@ -76,6 +77,7 @@ stdenv.mkDerivation (rec {
>    buildInputs = [
>      ncurses
>      zlib
> +    zstd

I remove both zlib and zstd in this file
and it seems that lldb can still be compiled with zlib and zstd support?
cmake found zlib and zstd anyway.
