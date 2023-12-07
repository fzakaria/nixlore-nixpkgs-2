From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 15:05:42 +0000
Message-ID: <258614.c1845512168@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1845512168
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin builds hit llvm/llvm-project#64226, which isn't surprising since `llvmPackages_17.libcxxabi` [needs macOS 10.13+](https://libcxx.llvm.org/index.html#platform-and-compiler-support). I propose marking `llvmPackages_17.libcxxabi` as broken for now and let @NixOS/darwin-maintainers look for fixes after this PR is merged.
