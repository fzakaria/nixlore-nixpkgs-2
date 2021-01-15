From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 17:41:19 +0000
Message-ID: <109461.c761082553@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761082553
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because you revert adding you as a maintainer and then adding you back. This will probably create some confusion and getting a merge conflict between those commits will probably be harder to resolve then individual reverts.

It's completely fine. I re-added Mihai as a courtesy because I don't *not* want their contributions, and removing their name entirely felt nasty. For the most part, the other changes need to be re-thought, however, as I outlined elsewhere.

The point of crafting a set of changes is to *reduce confusion*. The intent of removing all these packages at once is to symbolize the fact I am undoing the entire merge, basically, *which is my intent*. If a conflict happens, that's life. A conflict did happen, it was trivial. I already reverted it; it's not a big deal.

Furthermore, re-adding some minor incidental changes from a series of patches that gets reverted is *extremely* standard protocol. I'm not trying to be an authority, but I'm also not exaggerating when I'm saying I've been doing some variation for this in FOSS projects for like, almost 15 years. It's completely run of the mill to largely revert changes, some minor conflicts notwithstanding, and incorporate small non-controversial ones. This is not weird or unusual, and it's very easy to understand. Again, I'm not sure what the point of this is other than to force your "help" onto this PR.

> You remove python packages we could keep and fine control is better than using a big bazooka.

Again: none of these packages meet the bar, IMO (as the maintainer of many related packages, and a user of many of them) to be included with the FPGA tooling in Nixpkgs, *yet, but maybe one day, they will*. You seem to be suggesting I have "removed some packages that are useful and meet the bar for inclusion" or something, as if it was an oversight. On the contrary: I am explicitly arguing that none of them should be added, and all of them should be removed. The only exception *might* be `textx`, which was only added as a dependency of all the others. I don't see a reason in keeping it when it supports nothing else.

> I would appreciate it if people would stop bikesheeding about almost everything lately.

Um, excuse me? *You* are the one literally on this PR, sitting here giving review comments requesting changes to my *whitespace formatting* saying things like, "I'm not a fan of this", as if you were going to be the one to maintain it (spoiler alert: you aren't.)

Frankly, despite the fact I have spent the better part of a decade working on Nixpkgs, and despite the huge utility of borg, stuff like this is exactly why I don't even bother making PRs these days. I'm honestly much better off just committing to `master`, like I usually do.

If you don't like bikeshedding, allow me to make a suggestion: review someone else's packages.
