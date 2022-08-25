From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 25 Aug 2022 18:40:02 +0000
Message-ID: <188086.r1085929773@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#pullrequestreview-1085929773
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple of requests/questions from me as the current Chromium maintainer:
- Are you willing to maintain that additional patch? I.e., I'll contact you if the patch breaks and you'll rebase it. I'm asking because I don't have the time and motivation for that and ~~would~~ will remove it before it delays a stable release.
- Is there a source for this patch or did you write it yourself?
- I'd appreciate more documentation for the patch. I'd include the description of your PR (which is good) in the commit message as well (the commit message is later way more important than what's online on GitHub). I'd also mention home-manager in the file so that everyone immediately knows what this is for and why it's still required.

In general I'm not keen on any additional Chromium patches but I'm fine with it as long as doesn't make maintaining Chromium even more time consuming.

PS: Oh, and please squash the fixup commit (although we can also do that when merging). And feel free to use `add` instead of `added`: https://cbea.ms/git-commit/
