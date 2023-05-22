From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Mon, 22 May 2023 15:09:20 +0000
Message-ID: <233386.c1557396243@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1557396243
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was, and still optimistic we can reach an agreement until the branch off - we are all responsive and engaged. Hence my response is a polite -1.

> Also, there was a lot more to be said. For instance, I think that https://github.com/NixOS/nixpkgs/pull/230196 might have also fixed the issue for @RaitoBezarius - as it makes the script iterate each attribute in settings individually.

I apologize for this @doronbehar but we were extremely close to the merge window when those changes got pulled in, with a subpar review, breaking the rule on breaking changes, without proper test coverage for `systemService` and basically with a 48 hours timelimit depending on me (one of the release manager) to test things…

While I do appreciate your efforts and the fact you were very engaged & responsive. We were not able to get out of the trouble with the multiples opened fixes which takes time to test and for which there is no consensus on what is the right thing.

The most important thing for a release is not to ship things that were tested by one person after breakage saying "it works on my machine" but that we take the time to find the right fix and the right semantics for what we want, especially to avoid over-breakages by piling up on fixes which apparently covers up for the previous issues / cornercases.

Do not put it on @ncfavier ; I would have merged the revert before the branch-off if no reasonable solution was not found at that moment, to be completely fair with you.

And do not put it on yourselves, that's the nixpkgs game, our goal is to stabilize the release, if those fixes would create more issues somehow: you would have been dragged into some unpleasant situation ; now you can take the time to figure out this during unstable, if it fixes new bugs that should be backported according to policies, those changes can end up in stable. I think it's a good thing.
