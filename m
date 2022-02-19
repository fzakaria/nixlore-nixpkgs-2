From: "L0g4n" <L0g4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sat, 19 Feb 2022 15:24:39 +0000
Message-ID: <156739.c1046042449@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046042449
X-GitHub-Login: L0g4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just my `CARGO_TARGET_DIR` which overrides the location of cargo placing the build artifacts in one common dir, instead of the default behavior of placing it in the current workspace at `target/`.
It does not really matter since it also happens with the default behavior when running 
`CARGO_TARGET_DIR="$PWD/target" cargo b`
