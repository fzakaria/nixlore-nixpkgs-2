From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 13 Oct 2021 23:20:05 +0000
Message-ID: <141397.c942791559@nixpkgs.nixlore.dev>
In-Reply-To: <141397@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#issuecomment-942791559
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough we seem to just disable compiler-rt sanitizers on musl so the patch seems completely moot

https://github.com/NixOS/nixpkgs/blob/a91ebff9812de6604193b492656680cca005fbe7/pkgs/development/compilers/llvm/5/compiler-rt/default.nix#L27-L28
