From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_zen: 6.4.7-zen1 -> 6.4.11-zen2; linuxKernel.kernels.linux_zen: 6.4.7-lqx1 -> 6.4.12-lqx1
Date: Wed, 23 Aug 2023 22:18:27 +0000
Message-ID: <251034.c1690718196@nixpkgs.nixlore.dev>
In-Reply-To: <251034@nixpkgs.nixlore.dev>
References: <251034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251034#issuecomment-1690718196
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh oops, forgot about that. Sorry. I'd like to change it, but git rebase acts up again (When I do git rebase -i HEAD and do the change, git tells me "The previous cherry-pick is now empty, possibly due to conflict resolution." Yes, I double checked that I'm using the right HEAD.) . Is there any alternative way to do that real quick?

You probably want to do `git rebase -i master` instead, since rebasing in the current HEAD will just rebase in the same branch you're currently (assuming you are in the branch that you used to do the PR).
