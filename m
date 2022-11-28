From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ngn-k: unstable-2021-12-17 -> 2022-11-27
Date: Mon, 28 Nov 2022 14:31:45 +0000
Message-ID: <203451.c1329212519@nixpkgs.nixlore.dev>
In-Reply-To: <203451@nixpkgs.nixlore.dev>
References: <203451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203451#issuecomment-1329212519
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, could you add an option to enable libc? Without it, there's no `sin`, `cos` and `exp` in ngn/k.

Sure, should it be off by default though? I'm also wondering if we maybe should always compile with clang like we do with CBQN – does ngn target clang primarily for optimizations?
