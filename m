From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: fix sandboxed builds
Date: Fri, 23 Apr 2021 20:39:21 +0000
Message-ID: <120310.c825913285@nixpkgs.nixlore.dev>
In-Reply-To: <120310@nixpkgs.nixlore.dev>
References: <120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120310#issuecomment-825913285
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Please use fetchpatch 

I just did this.

One question: can github possibly garbage collect a patch if the upstream PR uses a merge strategy that modifies the history (e.g. rebase or squash)?
