From: "L0g4n" <L0g4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sun, 20 Feb 2022 17:10:08 +0000
Message-ID: <156739.c1046281324@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046281324
X-GitHub-Login: L0g4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that makes sense (considering compiling inside with `nix-shell -p cargo` or `nix-shell --pure -p cargo` works fine).
One thing though, I guess this is a linux specific thing with GLIBC, as my arm64 darwin (using clang and the LLVM linker) works fine with the same config?
