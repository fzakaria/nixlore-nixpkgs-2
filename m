From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 03:57:04 +0000
Message-ID: <144808.c962389569@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962389569
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean, what error? My guess is this is a nixpkgs-review bug, and not the derivation failing. Of course you could disable the two tests, that's what I would have done if upgrading the package didn't "fix" it (at least outside of nixpkgs-review)
> 
> It is not unlikely to `nixpkgs-review` to have a bug, but considering that in this case the bug is inside a build I think it is unlikely. I would still disable those tests just to be sure.

As it can be seen on the result of `ofborg build`, yeah, the package still fails to build with those two tests.
