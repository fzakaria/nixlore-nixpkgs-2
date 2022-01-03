From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] clang_{11,12,13,git}: enable RTTI
Date: Mon, 03 Jan 2022 15:49:21 +0000
Message-ID: <152054.c1004182154@nixpkgs.nixlore.dev>
In-Reply-To: <152054@nixpkgs.nixlore.dev>
References: <152054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152054#issuecomment-1004182154
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt this is necessary. `LLVM_ENABLE_RTTI` is a flag for `llvm` which doesn't appear to be used at all by the `clang` build and if so, it would be inherited via `${libllvm.dev}/lib/cmake/`. Grepping for `LLVM_ENABLE_RTTI` in the clang dir for LLVM 11 and HEAD gives no results.
