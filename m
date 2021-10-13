From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 13 Oct 2021 06:55:09 +0000
Message-ID: <141397.rc727752683@nixpkgs.nixlore.dev>
In-Reply-To: <141397.patch.a410420844fe@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev> <141397.patch.a410420844fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#discussion_r727752683
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/compiler-rt/default.nix b/pkgs/development/compilers/llvm/5/compiler-rt/default.nix
> @@ -55,10 +55,10 @@ stdenv.mkDerivation {
>      # https://github.com/llvm/llvm-project/commit/947f9692440836dcb8d88b74b69dd379d85974ce
>      ../../common/compiler-rt/glibc.patch
>      ./gnu-install-dirs.patch
> -  ] ++ lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch

why are the patches reordered on llvm 5 only?
