From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 20:20:03 +0000
Message-ID: <228139.c1652437173@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1652437173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages.cryptography` cross will be fixed by #212795, so not a regression

I already have the equivalent of that PR in my tree.  `python3Packages.cryptography` cross-compiled before cherry-picking this PR, and failed after.

Granted I'm not using exactly #212795's commits, but that PR has been such a headache to review; the author doesn't seem to believe in using the "commit suggestion" button, or even putting each response in a separate commit.  They just squash+forcepush making the reviewers re-review the whole thing.  It's kind of annoying.
