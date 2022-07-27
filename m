From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/stdenv/cross-compilation.chapter.md: explain tuples
Date: Wed, 27 Jul 2022 16:09:18 +0000
Message-ID: <180030.c1196959980@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030#issuecomment-1196959980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure; I'm still interested in this I just no longer thing it will get resolved with a single PR. 

> I just don't have a lot of capacity to think about this atm.

Totally understand.  When you do have a bit of time I would really appreciate it if you could take a look at #180964.  It looks big and complicated but it's pretty easy to review.  There are simple instructions for verifying that it does not change any behavior, so reviewing basically boils down to deciding it if it is a net improvement in readability (which I hope is obvious, but maybe not).

If #180964 merges then there are a bunch of one-liner corrections (which *do* change behavior) to that logic that I would like to submit.  Those can be submitted/reviewed independently and concurrently.  The control-flow restructuring in #180964 makes the need for those corrections (and their effects) much more obvious.
