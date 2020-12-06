From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sun, 06 Dec 2020 03:08:00 +0000
Message-ID: <105968.rc536942438@nixpkgs.nixlore.dev>
In-Reply-To: <105968.rc536830279@nixpkgs.nixlore.dev>
References: <105968@nixpkgs.nixlore.dev> <105968.rc536830279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105968#discussion_r536942438
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -46,7 +55,6 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DENABLE_TESTS=OFF"
> -    "-DUSE_INTERNAL_LLVM_LIBRARY=OFF"

Was removed in the previous PR, I've added it back and updated the flags to keep up with upstream's requirements
