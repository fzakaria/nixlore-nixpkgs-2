From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: disable failing 'DebugInfo/X86/vla-multi.ll' on armv7l
Date: Sat, 26 Jun 2021 16:35:15 +0000
Message-ID: <128139.rc659190276@nixpkgs.nixlore.dev>
In-Reply-To: <128139.patch.68bc5b42240c@nixpkgs.nixlore.dev>
References: <128139@nixpkgs.nixlore.dev> <128139.patch.68bc5b42240c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128139#discussion_r659190276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
> @@ -96,6 +96,7 @@ in stdenv.mkDerivation (rec {
>      rm test/DebugInfo/X86/convert-debugloc.ll
>      rm test/DebugInfo/X86/convert-inlined.ll
>      rm test/DebugInfo/X86/convert-linked.ll
> +    rm test/DebugInfo/X86/vla-multi.ll

That is disabling the test for every i383 platform not only armv7l
