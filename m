From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 23:39:11 +0000
Message-ID: <228139.c1652687362@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1652687362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already have the equivalent of that PR in my tree. `python3Packages.cryptography` cross-compiled before cherry-picking this PR, and failed after.

Sorry it was not this PR, but rather #245475 which [breaks #212795](https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1652686302).  I cherry-picked both before running the rebuild.
