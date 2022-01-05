From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3: Fix clang / llvm build with optimizations
Date: Wed, 05 Jan 2022 16:50:18 +0000
Message-ID: <103715.c1005895311@nixpkgs.nixlore.dev>
In-Reply-To: <103715@nixpkgs.nixlore.dev>
References: <103715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103715#issuecomment-1005895311
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this against latest staging again.
This PR is currently less important, since optimizations are disabled by default now.
@FRidh If you ever want to re-enable them, this PR solves the `configure: error: llvm-profdata is required for a --enable-optimizations build but could not be found.` issue.
For now, feel free to close this if there is no interest, re-building against staging takes to long even on my machine to actively maintain this off-branch.
