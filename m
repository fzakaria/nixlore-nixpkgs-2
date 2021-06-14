From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Mon, 14 Jun 2021 12:44:43 +0000
Message-ID: <126829.c860654515@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-860654515
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal reproducer for this seems to be ~~`pkgsCross.aarch64-darwin.buildPackages.llvmPackages_11.clang` or even `pkgsCross.aarch64-darwin.buildPackages.llvmPackages_11.libstdcxxClang`~~ `pkgsCross.aarch64-darwin.buildPackages.pbzx` or rather `pkgsCross.aarch64-darwin.buildPackages.python3`.
