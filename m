From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Mon, 19 Dec 2022 18:37:46 +0000
Message-ID: <204125.c1358082967@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1358082967
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not 100% a blocker we need to compile mesa itself with a newer LLVM (at least 15.0, though our current git works) to support newer Radeon cards (RDNA3/rx7900xt/rx7900xtx) which is gfx1100

Currently llvmPackages_git.compiler-rt-libc is broken due to some patches we don't need, though I'm bringing up llvm_15 sometime soon-ish so we can properly have support for these cards along with a newer llvm version
