From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: clean up code
Date: Tue, 15 Nov 2022 15:52:26 +0000
Message-ID: <201311.rc1022967363@nixpkgs.nixlore.dev>
In-Reply-To: <201311.patch.5b3eccd1086c@nixpkgs.nixlore.dev>
References: <201311@nixpkgs.nixlore.dev> <201311.patch.5b3eccd1086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201311#discussion_r1022967363
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -61,34 +59,23 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;
>  
> -  patches = lib.optionals (lib.versionAtLeast kernel.version "5.19" && lib.versionOlder kernel.version "5.20") [
> -    # binutils-2.39 support around init_disassemble_info()
> -    # API change.
> -    # Will be included in 5.20.
> -    ./5.19-binutils-2.39-support.patch

There is no kernel 5.19 in the tree.
