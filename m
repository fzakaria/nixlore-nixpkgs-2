From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.llvm: fix build on armv7l-linux
Date: Thu, 04 May 2023 13:05:43 +0000
Message-ID: <229821.rc1184987736@nixpkgs.nixlore.dev>
In-Reply-To: <229821.patch.d4c2564bb6d3@nixpkgs.nixlore.dev>
References: <229821@nixpkgs.nixlore.dev> <229821.patch.d4c2564bb6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229821#discussion_r1184987736
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
> @@ -239,12 +239,6 @@ in
>      rm test/tools/gold/X86/split-dwarf.ll
>      rm test/tools/llvm-dwarfdump/X86/prettyprint_types.s
>      rm test/tools/llvm-dwarfdump/X86/simplified-template-names.s
> -
> -    # !!! Note: these tests are removed in LLVM 16.
> -    #
> -    # See here for context: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999790443
> -    rm test/CodeGen/RISCV/rv32zbp.ll

Apologies… I was certain removing them but I think I made a mistake somewhere, thank you!
