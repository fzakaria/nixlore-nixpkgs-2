From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsLLVM.llvmPackages.stdenv does not work: fatal error: 'cstdio' file not found
Date: Sat, 26 Mar 2022 10:31:29 +0000
Message-ID: <153759.c1079658084@nixpkgs.nixlore.dev>
In-Reply-To: <153759@nixpkgs.nixlore.dev>
References: <153759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153759#issuecomment-1079658084
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a different, but possibly related issue. `aarch64-multiplatform` should use `gcc` and `libstdc++` by default and consequently the LLVM stdenv should also rely on `libstdc++`. Seems like something is going wrong there.
