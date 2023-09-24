From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Sun, 24 Sep 2023 17:05:29 +0000
Message-ID: <256927.c1732621385@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1732621385
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is done via environment variables just like `fetchFromGitHub` does (in fact I copied it from there), I don't see the problem?

Sure, but how do you pass those variables? The only viable solution I found was to tweak nix-daemon systemd unit, which is also stored in /nix/store.

>Instead of removing functionality I propose refactoring a bit to make the functions in here public (namely: mkPianoteq, fetchPianoteqTrial, fetchPianoteqWithLogin) so users can then easily build their own package in a couple lines instead of depending on nixpkgs being always up to date or needing to submit a PR for some version in particular.

Not sure I follow how this would work. Could you provide an interface of what you want to see? For example, what should I put into configuration.nix in your version of things?
