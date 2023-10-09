From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.3.0 -> 0.4.1
Date: Mon, 09 Oct 2023 23:25:18 +0000
Message-ID: <257430.c1754054358@nixpkgs.nixlore.dev>
In-Reply-To: <257430@nixpkgs.nixlore.dev>
References: <257430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257430#issuecomment-1754054358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't use merge in PR's here, instead rebase if you have to update the branch.
> > There should only be one commit in this PR, use `git rebase` to drop the merge and fixup the commits.
> 
> Are these official instructions or your personal opinions as I don't see this in the contributing page? I just followed instructions on the contributing.md to the letter.

Not having merge commits is common PR hygiene, rebasing is cleaner when the commit hashes don't have to be preserved and there's a conflict.
 
> It states that squashing commits isn't required if they give context to an additional change.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

This line applies 

> If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. Use git rebase -i.


Having more than one trivial update commit to the same package in a PR is logically unnecessary.
