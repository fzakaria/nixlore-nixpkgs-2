From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 03 Oct 2023 04:53:00 +0000
Message-ID: <258614.c1744208291@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1744208291
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed a few things, got clang working and libunwind builds now! Clang is working since I rebased the gnu install dirs patch. I'll look into rebasing the other gnu install dirs patches which should make everything working. But now I should be able to try this out with Zig compiler development now since the essentials build.

## Builds & Works

- llvm
- clang
- compiler-rt
- openmp
- lld
- libunwind
- lldb (fails to launch due to a linked lib error at rt, needs gnu install dirs patch?)

## Broken

- libcxxabi (bad patch)
- libcxx (bad patch)
