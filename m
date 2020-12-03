From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Thu, 03 Dec 2020 09:04:51 +0000
Message-ID: <105439.c737766078@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-737766078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we mark it as broken it will stop being built right?

You can't build it on darwin at all.

> That means that even if it gets fixed by a more general big sur fix we won't notice.

Yeah but otherwise we get failures until it is fixed which is not great especially when other PRs see failing builds in their nixpkgs-review.

> Since it was broken by a more general change, it's likely it will be fixed by a general change too.

I wouldn't count on that.

If you mark it as broken on darwin I would merge it.
