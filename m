From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Tue, 06 Apr 2021 17:11:08 +0000
Message-ID: <118661.c814287307@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-814287307
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a member of the Nix organization, but some potentially useful questions to ask here are:

- What is the probability that a push directly to master by a NixOS-member will introduce a new issue?

- How much lower is the probability that a pull request by a NixOS-member will introduce a new issue compared to a direct push?

- Does forcing everything through PRs motivate less atomic, and larger commits/changes?

- Enforcing PRs will likely reduce the output of the core NixOS members. By how much?


### A practical example
*(with made up numbers)*
Pushing directly to master: 10% chance of introducing breakage
Creating a PR: 3% chance of introducing breakage
Having to go through PRs instead of pushing directly halves the number of bugfixes that are shipped

With these made up numbers, what will lead to the fewest issues over time? Allowing direct pushes to master, or forcing everything to go through PRs?

---

It is not obvious that enforcing PRs for core maintainers will lead to a more "polished product". Rather, over time - it might not be able to keep up, and end up accumulating more issues.

Measuring/estimating what these numbers actually are might provide some useful insights.
