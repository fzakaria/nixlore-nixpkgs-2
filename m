From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add lizelive
Date: Tue, 09 May 2023 21:21:13 +0000
Message-ID: <230954.c1540907830@nixpkgs.nixlore.dev>
In-Reply-To: <230954@nixpkgs.nixlore.dev>
References: <230954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230954#issuecomment-1540907830
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres no why did you close the pr and why are you being rude.

You started it with a "I don't wanna talk", and you are the one complaining about rudeness?

I needed to stalk your history in order to understood why you opened such a PR to begin with.

> I read the guide and see nothing against this.

Each pull request is processed in parallel and independently by our CI machinery.

When you create two PRs that depends one of the other, the second PR will throw a syntax error and will remain in an unusable, blocked state until the merge of the blocking PR. (AFAICR there is no tool to "draw the dependency flow" of PRs yet.)

This is why PRs to merely add a new maintainer are almost inexistent - most of time they will be a single commit from a larger PR.

And, **again**: you said "I don't wanna talk".
This is trollish behaviour, even accounting for your herculeous work on updating starsector.

> At this point I'm really frustrated because this is trival change i have been trying to get in for 4 days.

Too much code, too little maintainers.

And we are in the meantime of the arrival of a new release. Many of us will be busy in a "bug quest" that happens these days, aka "Zero Hydra Failures".
