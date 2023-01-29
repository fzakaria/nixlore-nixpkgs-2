From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Sun, 29 Jan 2023 05:21:14 +0000
Message-ID: <197478.c1407565382@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1407565382
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What version of Cargo/rustc/LLVM is used in the test? Specifying an incompatible version of LLVM in LLVM_COV/LLVM_PROPDATA may result in failure to generate coverage.

rustc/Cargo 1.66.1, and LLVM 14.0.6 (which is both the version that we get llvm-cov and llvm-profdata from, as well as the version we compile rustc with).

I wonder why an error isn't being thrown by rustc if the coverage couldn't be generated, if that's the case...
