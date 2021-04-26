From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 26 Apr 2021 16:12:39 +0000
Message-ID: <118661.c826967679@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-826967679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar regarding https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/direct-push.yml I got a question:

I interpreted your suggestion to use some kind of bot for backporting (well, except for complex backports & conflicting revs) as a "mid-term" solution and that it's fine backport by a push (in most of the cases). To [quote myself](https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816764675):

> [...] finding out whether it's fine to backport is already part of the "main" PR and that's why I actually consider a backport (i.e. a push to a release branch) part of the merge process.

I skimmed through the comments after that and didn't find any disagreement. Now I'm a bit confused since the action states that pushes to release branches are discouraged as well (the action doesn't seem to be triggered currently btw - probably because it's not on release-20.09). Would you mind clarifying whether that's true per se (if so, I'd like to mention that I'm still against it - until we have a bot for that) or if it's just the wording that I misunderstood?

In the latter is the case, I'm happy to file a PR :)
