From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.19.0 -> 0.20.0
Date: Tue, 27 Oct 2020 07:07:12 +0000
Message-ID: <101753.c717035738@nixpkgs.nixlore.dev>
In-Reply-To: <101753@nixpkgs.nixlore.dev>
References: <101753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101753#issuecomment-717035738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind checking whether we can drop `llvmPackages_10` from buildInputs along with `LIBCLANG_PATH`?

No, fails the same way it used to fail before. FWIW, `clang` is listed officially as a dependency, so for sure it can't be dropped completely: https://gitlab.com/sequoia-pgp/sequoia/-/tree/v0.20.0#arch-linux . I tried more things - using `llvmPackages_10.llvm` and `llvmPackages_10.llvm.out` in inputs...
