From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sun, 06 Dec 2020 03:33:55 +0000
Message-ID: <105968.rc536945764@nixpkgs.nixlore.dev>
In-Reply-To: <105968.rc536830279@nixpkgs.nixlore.dev>
References: <105968@nixpkgs.nixlore.dev> <105968.rc536830279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105968#discussion_r536945764
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -46,7 +55,6 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DENABLE_TESTS=OFF"
> -    "-DUSE_INTERNAL_LLVM_LIBRARY=OFF"

It does take less time to compile when you're using the non-vendored LLVM though :^)
