From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coredns add plugins
Date: Sun, 11 Dec 2022 17:14:40 +0000
Message-ID: <205649.r1212727405@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649#pullrequestreview-1212727405
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few things:
1. This should show the use of pinned plugin versions to ensure reproducibility.
2. Additionally, to improve UX, you should introduce FOD hash validation by checking the `go.sum` files.

All in all, I'm not really sure how I feel about this. I think it *could* work, but ideally we'd do something like I did in https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1253111596, but that has its own issues.

*wishes for WebAssembly plugins to avoid all of this pain*
