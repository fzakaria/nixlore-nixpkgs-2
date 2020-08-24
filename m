From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test: colour machine names
Date: Mon, 24 Aug 2020 14:13:25 +0000
Message-ID: <96152.c679152253@nixpkgs.nixlore.dev>
In-Reply-To: <96152@nixpkgs.nixlore.dev>
References: <96152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96152#issuecomment-679152253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the python logging module even needed? `print` should be thread-safe, no? What is the issue with the current `eprint` method?

Things still weren't thread-safe, as I wrote in the linked comment.
I also experienced some random stalls, which are probably connected to the non-thread-safety.

> I am actually a bit reluctant to ask a contributor to implement something completely different from what they change in a PR.

Agreed, but I'd also be hesitant adding more features into something we end up needing to refactor anyways. Maybe it's best to keep this PR open, until someone picked up the initial refactor.
