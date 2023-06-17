From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sat, 17 Jun 2023 15:42:53 +0000
Message-ID: <238266.c1595791185@nixpkgs.nixlore.dev>
In-Reply-To: <238266@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#issuecomment-1595791185
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you detail more what is meant by zstd support and what does it bring concretely?

@RaitoBezarius This enables features like [`clang -gz=zstd`](https://github.com/llvm/llvm-project/commit/a0365abad8113d7e60294c5e581c24ec06ba037e) (compressing debug sections with zstd) and corresponding [support](https://reviews.llvm.org/D133548) in [`lld`](https://github.com/llvm/llvm-project/commit/449f2ca146dde0ef14c9837f71d4a0be92ca4843) and in the LLVM binutils.
