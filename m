From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: backport PR 296
Date: Mon, 28 Aug 2023 06:38:33 +0000
Message-ID: <251800.c1695115685@nixpkgs.nixlore.dev>
In-Reply-To: <251800@nixpkgs.nixlore.dev>
References: <251800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251800#issuecomment-1695115685
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I added the necessary to update correctly the default path in the derivation.
> 
> So you tested if adding `https://patch-diff.githubusercontent.com/raw/ErikReider/SwayNotificationCenter/pull/296.patch` to the patches would be enough instead of moving us 10 commits into the unstable?
> 
> (Not trying to be aggressive, just asking as it sounds like a better solution)

Thanks for the edit of the initial message, I actually found the original one a bit aggressive indeed.

In the end, I tried to apply the PR patch, but it was not working, it would have required to get the other commits and thus defeated the purpose. I ended up backporting the fixes of the PR directly on the 0.9.0. Tell me if it seems correct to you
