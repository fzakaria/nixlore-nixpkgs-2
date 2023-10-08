From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llvmPackages_17
Date: Sun, 08 Oct 2023 20:25:55 +0000
Message-ID: <257654.c1752153965@nixpkgs.nixlore.dev>
In-Reply-To: <257654@nixpkgs.nixlore.dev>
References: <257654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257654#issuecomment-1752153965
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of Darwin-related questions:

1. #256590 fixes Darwin cross. Should I wait for that to be merged before suggesting Darwin cross changes (or do it in a separate PR depending on timing)?
2. libc++ 17 [requires][1] the 10.13. SDK to build. Is the plan to revert https://github.com/llvm/llvm-project/commit/c73c3a078a130c4180a9d3626dcbc408992d53f9 (and hope nothing else requiring 10.13 has crept into libc++), or is x86_64-darwin going to be broken until the SDK is bumped?

[1]: https://discourse.llvm.org/t/libc-bumping-minimal-deployment-target-for-building-the-dylib-static-library-on-macos/68912
