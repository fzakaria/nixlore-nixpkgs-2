From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 19:36:33 +0000
Message-ID: <194634.rc999864251@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999790443@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999790443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999864251
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
> @@ -0,0 +1,299 @@
> [...]
> +    # skip failing X86 test cases on 32-bit ARM
> +    rm test/DebugInfo/X86/convert-debugloc.ll
> +    rm test/DebugInfo/X86/convert-inlined.ll
> +    rm test/DebugInfo/X86/convert-linked.ll
> +    rm test/tools/dsymutil/X86/op-convert.test
> +    rm test/tools/gold/X86/split-dwarf.ll
> +    rm test/tools/llvm-dwarfdump/X86/prettyprint_types.s
> +    rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s

Here is the full build log: [llvm_15.log](https://github.com/NixOS/nixpkgs/files/9823656/llvm_15.log)
You can also use community aarch64 NixOS box to build for armv7l-linux (see https://github.com/nix-community/aarch64-build-box/pull/133)
