From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Wed, 20 Sep 2023 08:10:52 +0000
Message-ID: <245394.c1727195962@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1727195962
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of, thank you **all** for helping with this PR and showing that these modules are still very much used!

Sorry for my quietness these last weeks due to vacation.

> That said, I begin to wonder if it is meaningful to hold back on the merge of this PR, @christoph-heiss. Your updates are not breaking any of the core services that people seem to actually use (git and meta), and the other services seem to be broken from the start, so a version bump wouldn't hurt them, either. I think that, strategically speaking, it would make sense to have this global minor version bump committed, and then flesh-out the rest in subsequent PRs (after all, we are on unstable). Otherwise, I feel like the testing process of this PR would take too long and make it disappear in the PR soup from hell, wasting everybody's time.

> even if some of the updated services won't work right off the bat, chances are that they didn't work at all in the first place, so their malfunction should not be a blocker for this PR. In addition, I have a bunch of fixes ready for at least half of them, so as soon as this PR lands, I can rapid-fire fixup PRs and stabilize much of the Sourcehut module in a short time. Maybe we could begin moving in that direction by undrafting this PR?

Later on today I will rebase this and re-update all of these components and then un-draft this! So hopefully it can finally get merged, such that we can pile all the other fixes on top.
