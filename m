From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 21:14:47 +0000
Message-ID: <135628.c905880485@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905880485
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah feel free to open a PR, unless you'd like to keep working on the other LLVM toolchains. It seems that this fix is only enough for llvm 11, and 10/12 are still running into some issues.

Not sure what you mean by a wrapped-clang available for cross-compile - the clang_11 you can build now should be wrapped. Is it missing some headers?
