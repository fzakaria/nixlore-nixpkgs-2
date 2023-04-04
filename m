From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Tue, 04 Apr 2023 13:45:07 +0000
Message-ID: <223282.rc1157281232@nixpkgs.nixlore.dev>
In-Reply-To: <223282.rc1157272853@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.rc1157272853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1157281232
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
> @@ -0,0 +1,433 @@
> [...]
> +    rm test/tools/llvm-dwarfdump/X86/prettyprint_types.s
> +    rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s
> +
> +    # !!! Note: these tests are removed in LLVM 16.
> +    #
> +    # See here for context: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999790443
> +    rm test/CodeGen/RISCV/rv32zbp.ll
> +    rm test/CodeGen/RISCV/rv64zbp.ll

Will remove
