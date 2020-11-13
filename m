From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 13 Nov 2020 09:49:54 +0000
Message-ID: <89775.c726664510@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-726664510
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I rebased and changed the base branch to 20.09...

Why?

Right now the base branch is `nixos-20.09`, which is a 'read-only' branch that is updated when the channel advances.
Development like this should happen against `master`. That way your changes aren't forgotten in the next release and the current release will remain stable.
It can be backported if it's a fix or an addition that doesn't break anything.

> Yikes, somehow GitHub requested a review from _everyone_ when I rebased and changed the base branch to 20.09...

It's best to create a new branch because of this. Unless I missed something, you should do that to rebase on master.
