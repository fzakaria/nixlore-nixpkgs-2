From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: add a warning for maintainerless derivations
Date: Tue, 03 May 2022 19:27:43 +0000
Message-ID: <170992.c1116479981@nixpkgs.nixlore.dev>
In-Reply-To: <170992@nixpkgs.nixlore.dev>
References: <170992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170992#issuecomment-1116479981
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about the `valid` changes mixed in here. 

`valid` is not exposed as a public API and breaking [the one other relevant open PR](https://github.com/NixOS/nixpkgs/issues?q=%22stdenv%2Fcheck-meta%3A%22+is%3Aopen+label%3A%226.topic%3A+stdenv%22) seems unlikely and is not a blocker regardless. Hence this is a moot point.

> Please at least split the valid change into a different commit, and reconsider making a separate PR for it.

I'm afraid you're a bit late for a separate PR (note how far this one has gone already) but I have split it into three commits with nicer, more detailed commit messages.

Also I just noticed there's merge conflicts again, on that.
