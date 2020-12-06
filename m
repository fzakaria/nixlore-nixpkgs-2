From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 10:25:14 +0000
Message-ID: <106036.c739482905@nixpkgs.nixlore.dev>
In-Reply-To: <106036@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739482905
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you know if check_suite works with the paths filter from pull_requests?
> 
> hmm, reading [docs.github.com/en/free-pro-team@latest/actions/reference/workflow-syntax-for-github-actions#on](https://docs.github.com/en/free-pro-team@latest/actions/reference/workflow-syntax-for-github-actions#on) it does not seem like you can require two conditions simultaneously. That's unfortunate.
> 
> Of course, if ofborg completed, and you do a build anyway, if there was no need to build it will simply fetch the manual from the cache.
> 
> By the way, what is the motivation to build the manuals? From a channel blocking point of view, this is only one of many potential blockers. I get that trying to build all blockers may be too much, but why pick this one (or two)? Because it breaks relatively often? Because it may be hard to debug? Or just to start somewhere?

We had several occasions where people broken NixOS modules with invalid docbook syntax. Also it's nicer if one would not need to re-build documentation after reading it just to check if also the syntax is correct.
