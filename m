From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sslh: update and refactor for RFC42
Date: Mon, 14 Aug 2023 11:27:28 +0000
Message-ID: <245855.c1677147524@nixpkgs.nixlore.dev>
In-Reply-To: <245855@nixpkgs.nixlore.dev>
References: <245855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245855#issuecomment-1677147524
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a Nix-only implementation in #208747 that was iterated on a few times before [this comment](https://github.com/NixOS/nixpkgs/pull/208747#issuecomment-1372545465) which I am taking out of a bit of context:
> It's just that this adds a whole bunch of code that's slow to evaluate, hard to debug, test and maintain. And yes that's half of nixpkgs already but I don't think it's a good idea to make this worse. Others might review and merge this PR, and I won't interfere with that, but personally I'm gonna abstain from this and focus on cleaner code instead.

After a long period of silence @h7x4 came in, reviving that PR with #246115 which also has output validation and a test alongside being written in a strongly-typed language. It should be a lot more robust.

Sorry about the trouble though— I've also been rebasing my PRs until this thing wraps up.
