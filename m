From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Sun, 17 Mar 2024 16:48:49 +0000
Message-ID: <201591.c2002535953@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-2002535953
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have the following in your configuration.nix for your system packages:
> 
> ```
> clang-tools
> llvmPackages.clangUseLLVM
> llvmPackages.bintools
> ```
> 
> Clang a c file. It gives and error. Clang a c file with -fuse-ld=lld and it gives the above error

@JustAnotherCodemonkey  Sorry but I failed to reproduce this, clang compiles without error on my machine. Could you provide the commit of your nixpkgs, the running platform, and a debug trace by running `NIX_DEBUG=1 clang -fuse-ld=lld -v a.c`.
