From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 20:29:42 +0000
Message-ID: <217428.rc1258883869@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258883869
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/bintools.nix b/pkgs/development/compilers/emscripten/bintools.nix
> @@ -0,0 +1,66 @@
> [...]
> +    lnLLVM llvm-objcopy objcopy
> +    lnLLVM llvm-strings strings
> +    lnLLVM llvm-as as
> +    lnLLVM llvm-nm nm
> +    lnLLVM llvm-cxxfilt c++filt
> +    lnLLVM llvm-addr2line addr2line
> +
> +    echo -n > $out/nix-support/libc-ldflags-before

why?, add a comment.
