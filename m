From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Mon, 30 Aug 2021 01:21:38 +0000
Message-ID: <135840.c907938043@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-907938043
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As much as I appreciate your optimizations, I wonder if the process is effective. Are you aware of the evaluation flamegraph? It's far from an accurate profiling tool, but might be useful, if you didn't already know about it.

No, at least not when I made this PR, I learnt about it after but I didn't come back to this.

> Some other approaches are to optimize the interpreter itself, to improve profiling tooling (I know @Mic92 is interested in this too) and to look for functions that are suitable for turning into a builtin.

Yeah, optimizing the interpreter and improve profiling tools are definitely better ideas than my patched up micro-optimizations. I will study the Nix source code and see if I can make some contributions.
