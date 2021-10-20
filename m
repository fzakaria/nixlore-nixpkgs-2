From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 20 Oct 2021 17:53:50 +0000
Message-ID: <141397.c947902571@nixpkgs.nixlore.dev>
In-Reply-To: <141397@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#issuecomment-947902571
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need to merge this directly into staging-next https://github.com/NixOS/nixpkgs/pull/141684. The patches actually fail on any non-glibc (including Libsystem) host platform so these are also failing on darwin, blocking e.g. qt5.qtmultimedia: https://hydra.nixos.org/build/156175263
