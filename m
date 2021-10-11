From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Mon, 11 Oct 2021 17:32:31 +0000
Message-ID: <141266.c940219197@nixpkgs.nixlore.dev>
In-Reply-To: <141266@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266#issuecomment-940219197
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why use both `guess=$(nproc 2>/dev/null || true)` and the `guessParallelism()` function.

forgot to remove it
