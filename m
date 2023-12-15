From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: update to edaa634
Date: Fri, 15 Dec 2023 18:14:37 +0000
Message-ID: <260026.c1858301481@nixpkgs.nixlore.dev>
In-Reply-To: <260026@nixpkgs.nixlore.dev>
References: <260026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260026#issuecomment-1858301481
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > EDIT: I'm not a _committer_, that's the issue. I'm a maintainer, but I haven't got commit/push access. That'll be it.
> 
> Gotcha! Yeah wasn't too sure how it works on forks.
> 
> Happy to keep the PR up to date or pass it over, whatever's easier! Interestingly enough it _does_ build on this side fully. Any logs of what you're seeing?

Yeah, that's the issue - push access.

I tried using the `libsForQt5` function with `.callPackage` - I'll try again later when I pull the latest rebase, but what commands are you using to build? I copied the current committed derivation to Input Leap locally for a Flake, but I had to make several changes, including for Avahi.
