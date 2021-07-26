From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Mon, 26 Jul 2021 09:35:58 +0000
Message-ID: <130424.c886542220@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-886542220
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with merging this PR with agda stuff as is, I guess it is easier for you guys to fix the extra regressions on master?

Yes and no. My proposal:

* Let me try fix `agda-categories` quickly
* Let's mark everything else that still fails as broken (I can send a PR) before merging `haskell-updates`
* Let's unbreak everything on `master` in its own pace
