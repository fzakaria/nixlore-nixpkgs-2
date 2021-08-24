From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 24 Aug 2021 21:21:32 +0000
Message-ID: <135477.c904985586@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-904985586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Here is another failure for backports-entry-points-selectable
> > [hydra.nixos.org/build/150608595/nixlog/1](https://hydra.nixos.org/build/150608595/nixlog/1)
> 
> I'd propose we merge #123573 into staging-next, then. We only need it for a single package, so can easily get rid of it. The `pytest-randomly` update is not too risky as it only has three direct reverse deps at the moment (mlrose, fonttools and httplib2).

I just decided that we are doing this if the 3 packages build. Not worth spending time on a package we remove in a week anyway.
