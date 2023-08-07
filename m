From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 21:46:13 +0000
Message-ID: <247490.c1668619819@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1668619819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 triples are ambiguous

Of course not.  Every valid 3-triple canonicalizes to exactly one canonical triple.  `config.sub` is the totally unambiguous specification for this mapping.

> Since when have prebuilt binaries been the source of truth about anything with Nixpkgs?

You misunderstand.  We're not picking brand new triples here.  This is about not breaking a decision we've already made.  That decision happened to be made in a way that allowed people on embedded platforms to use vendor toolchains, so they've been using them.  We shouldn't break that without warning.

> I might be able to in fact contact an engineer who works on compilers at ARM. Would that help assuage you that we are doing nothing sketchy here?

Since they probably don't own a time machine, no it wouldn't.  You've seriously misunderstood my point here.  I'm not looking to them as a source of authority.  I'm pointing out that we made a decision that allowed downstream to use these toolchains, so we shouldn't break that.

I'm going to propose a compromise in my next comment.
