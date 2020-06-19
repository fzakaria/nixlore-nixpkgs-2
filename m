From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 01:41:26 +0000
Message-ID: <90260.c646388222@nixpkgs.nixlore.dev>
In-Reply-To: <90260@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#issuecomment-646388222
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn 

> can I do something to get a Haskell label on my PR?

I think ofborg is supposed to do it automatically.  I'm not sure what is happening here.

> the build error @GrahamcOfBorg is complaining about

I actually just figured out how to reproduce this locally, and I wrote a short blog post about it:
https://functor.tokyo/blog/2020-06-02-evaluating-nixpkgs

I think you're right that these errors aren't related to this PR.  However, they are things that prevent PRs like https://github.com/NixOS/nixpkgs/pull/90032 from being merged in.  It is mostly @peti who fixes these up, but if you were willing to send a PR fixing some of these evaluation errors, @peti and I would really appreciate it.  (It would make @peti's job easier when he goes and merges `haskell-updates` into `master`.)
