From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ofborg: aarch64-darwin builders are not timing out
Date: Thu, 28 Apr 2022 21:00:17 +0000
Message-ID: <170816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170816
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of my PRs have their CI stuck, passing all the checks except aarch64-darwin, which haven't run for ~2 days now.  It used to be that these builders would time out after three hours and the timeout would be categorized as "neutral".

Could we please fix this?

A bunch of my PRs have the "orange dot" on them because of this.

Here's one that's been stuck for two days: [ghc, ghc.passthru.tests, haskell.compiler.ghc865Binary, haskell.compiler.ghc865Binary.passthru](https://github.com/NixOS/nixpkgs/pull/168213)

I had some that were stuck for even longer, but on Tuesday I went around saying "ofborg eval" on them in the hopes that they would get unstuck.

Most reviewers don't look at PRs until they pass CI (unless specifically asked to), so this is preventing PRs from getting reviewed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170816
