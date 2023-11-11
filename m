From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Sat, 11 Nov 2023 12:06:31 +0000
Message-ID: <252057.c1806799235@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1806799235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In comparison, if we use the latest base branch, we don't need to make that trade-off, we can have the best of both worlds.

And nondeterministic, unreproducible tests.

> If you set this to 1 week, it means that I'd have to rebase my WIP PR's every week to even get CI to run (even if nothing changed about the checks!).

Yes, you should always rebase your PR if you want to run CI again.  This is how it ought to work.

> people can still make new PR's that don't use the new checks.

Nope, they'll always use the latest test vectors, since those are in-tree.  The only thing that's a week-old is the **binaries** for the tests.  Since nobody's stupid enough to compile the test vectors into the binaries, this isn't a problem.
