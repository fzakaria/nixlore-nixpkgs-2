From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 11 Mar 2022 13:50:21 +0000
Message-ID: <122608.c1065131622@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1065131622
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rihardsk thanks for the feedback! I defiantly intend to push the ball forward on this PR, however my work situation changed soon after I submitted this PR and I haven't had much spare time atm to continue working on it. 

> I know that this PR might be obsolete and there now seem to be some other PRs tackling the same problem

I'm not aware of any other PRs which provide a better solution to the problem this PR is trying to address so I hope we can get this PR merged eventually.

> EDIT: it seems that the error is caused by "popularity_contest" strategy having a "layer_limit" set that is higher than the actual number of dependencies in the subgraph.

Nice, I'll try to replicate this in tests and see if can catch it early to provide better feedback to the user.

@roberth you wrote [above](https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-939287211) that:
> It'd be most effective if you could help with the merge-readiness part.

what would have to be done (apart from rebasing and resolving conflicts) for this PR to be considered merge ready?
