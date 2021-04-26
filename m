From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 26 Apr 2021 16:40:15 +0000
Message-ID: <118661.c826986156@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-826986156
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I fully agree with that. I have a follow-up question then: do you plan to remove the action after the 21.05 branchoff from the new release branch if no automation is available until then (IIRC it's not so far to branch-off).

I hope to get that going soon, but yeah. https://discourse.nixos.org/t/automating-pr-backports/12565 was quite so I'll prepare a prototype this week.

> And, does it make sense then to file a PR where I alter the wording to make it clear that backports via a push are fine until we have the necessary automation?

Adding some documentation how to use github cli to open a PR would be helpful for backport even for those backports that won't be trivial. I hope to tackle the backporting action soon so I'd prefer not to make changes in the opposite way :)
