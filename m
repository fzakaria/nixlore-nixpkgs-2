From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 20:57:00 +0000
Message-ID: <206449.rc1051153680@nixpkgs.nixlore.dev>
In-Reply-To: <206449.r1221454360@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev> <206449.r1221454360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449#discussion_r1051153680
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/sources.nix b/pkgs/development/tools/misc/coreboot-toolchain/sources.nix
> @@ -0,0 +1,93 @@
> [...]
> +    name = "compiler-rt-15.0.0.src.tar.xz";
> +    archive = fetchurl {
> +      sha256 = "0ggalalb0jafvfv7mfk4mdwh23ihxvcqakzz9b7jxqyr0w2cl4ci";
> +      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-15.0.0/compiler-rt-15.0.0.src.tar.xz";
> +    };
> +  }
> +  {
> +    name = "clang-tools-extra-15.0.0.src.tar.xz";

Remove, not used.
