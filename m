From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 15:14:55 +0000
Message-ID: <144949.c962628514@nixpkgs.nixlore.dev>
In-Reply-To: <144949@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#issuecomment-962628514
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  * `staging` is a good idea. I will try to exclude the packages (causing the massive rebuilds) into separate `staging`-PRs. And try to get the remaining packages merged into `master`.
> 

:+1: 

> * "treewide" is sounds good. Should i remove the "part 1"? i submitted few months ago a similar part 1.

I think keeping part 1 is ok considering that you're already opened "part 2" PR. This makes it easier to understand that there is a sense of continuation between this series of commits.

> * about formatting: i simply ran `nixpkgs-fmt` and if the diff is _minor_ applied it. I think this is something that is wanted for future PRs.

It still generates some mental overhead to understand what changes are only cosmetic and what are actually the important changes of the PR. Also it may generate unnecessary merge conflicts with other opened PRs.

Just to be clear, some files does looks much better now. And I do prefer to trust the good will of people, so this is why I said I will not ask you to remove the changes. Just a consideration for future PRs similar to this.
