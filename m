From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 18:14:26 +0000
Message-ID: <196624.c1284397451@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284397451
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > the PR just needs to be manually done
> > > ~ sandro on matrix
> > 
> > 
> > So I think we merge this PR with changes for the 22.11 release notes including the removal of polymc, and for 22.05 a manual backport PR which changes the 22.05 notes and is worded differently because the polymc package isn't getting removed there.
> 
> Sounds good to me, I'll add another commit for updating the 22.11 release notes for easy cherry-picking
> 
> When we backport, we might consider putting it in #196721, as that only exists to be a dependency for this backport

I've updated the release notes for 2211 and 2205 to do that. On the todo list we're now only waiting for confirmation that we want to remove PolyMC entirely, preferably by @cleverca22 and @starcraft66
