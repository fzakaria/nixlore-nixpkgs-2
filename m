From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mold: 2.1.0 -> 2.2.0 + refactor
Date: Mon, 25 Sep 2023 10:59:53 +0000
Message-ID: <257084.c1733437441@nixpkgs.nixlore.dev>
In-Reply-To: <257084@nixpkgs.nixlore.dev>
References: <257084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257084#issuecomment-1733437441
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin `mold` [switched](https://github.com/rui314/mold/commit/6cac0aba6ac52512601abc1373a6ed375ffd9123) to using the `cstdlib` header to get the `std::aligned_alloc` function. The function is not available in the default version of the LLVM toolchain for Darwin builds. I've updated the toolchain, so the issue should be fixed now.
