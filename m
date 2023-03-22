From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 11:44:59 +0000
Message-ID: <222376.c1479409702@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1479409702
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we re-open this pull request so we can continue iterating on this idea?
> 
> No, my opinion on this hasn't changed. One or two providers isn't worth the ongoing maintenance.

As @zimbatm said, Scalr is a major player in the Terraform ecosystem. I feel like the benefit to the community would be substantial and with further refinement, I bet we could reduce the amount of conditional logic such that it is even less than what I described in #222462. I'd like to open this PR back up, play around with some ideas (I would prefer to not open further PRs as it feels spammy here and the discussion can live in one place), and try to come to a solution that is more palatable. As I said earlier, I'm happy to be the maintainer of my changes and I have no issue with troubleshooting the GitHub action as well if it were to break.
