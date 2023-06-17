From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sat, 17 Jun 2023 15:48:09 +0000
Message-ID: <238266.rc1233083521@nixpkgs.nixlore.dev>
In-Reply-To: <238266.r1484846591@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.r1484846591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233083521
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/lldb/default.nix b/pkgs/development/compilers/llvm/16/lldb/default.nix
> @@ -4,6 +4,7 @@
>  , cmake
>  , ninja
>  , zlib
> +, zstd

I don't see anything in `lldb` (as of LLVM 16) that uses `zstd` (and I believe LLVM projects should inherit `zstd` from `propagatedBuildInputs` from `llvm` anyways).

Is there some functionality in `lldb` that requires `zstd` as a dep here?
