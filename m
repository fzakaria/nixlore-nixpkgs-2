From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Thu, 17 Mar 2022 21:51:25 +0000
Message-ID: <162070.rc829540802@nixpkgs.nixlore.dev>
In-Reply-To: <162070.patch.239cb0b66239@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev> <162070.patch.239cb0b66239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#discussion_r829540802
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
> @@ -19,6 +19,7 @@ PLATFORMS=(
>    aarch64-apple-darwin
>    powerpc64le-unknown-linux-gnu
>    riscv64gc-unknown-linux-gnu
> +  mips64el-unknown-linux-gnuabi64

@a-m-joseph Please rebase this PR so it only adding this line.
