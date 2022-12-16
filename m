From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 20:56:53 +0000
Message-ID: <206449.rc1051153538@nixpkgs.nixlore.dev>
In-Reply-To: <206449.r1221454360@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev> <206449.r1221454360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449#discussion_r1051153538
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/sources.nix b/pkgs/development/tools/misc/coreboot-toolchain/sources.nix
> @@ -0,0 +1,93 @@
> [...]
> +    name = "cmake-15.0.0.src.tar.xz";
> +    archive = fetchurl {
> +      sha256 = "13wfz362g6js8d67wbx050ga70y2m2vb2g94i32jz38gs339cc1a";
> +      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-15.0.0/cmake-15.0.0.src.tar.xz";
> +    };
> +  }
> +  {
> +    name = "compiler-rt-15.0.0.src.tar.xz";

Remove, not used.
