From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mt-st to verision 1.4
Date: Sun, 27 Aug 2023 17:44:16 +0000
Message-ID: <162253.c1694723676@nixpkgs.nixlore.dev>
In-Reply-To: <162253@nixpkgs.nixlore.dev>
References: <162253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162253#issuecomment-1694723676
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm _tentatively_ closing this for a few _minor_ reasons:
- I suspect jumpstarting the review process and getting this across the finish line would require a few rounds of changes, and there isn't any signal that they'll happen. (There was one request to update the commit/PR name that hasn't been adopted. Standards in nixpkgs have also continued to evolve since this was opened, and a fresh review will likely require changes to meet them.)
- It doesn't sound like the author has a setup they can use to validate the version update at the moment, and it sounds like it will be non-trivial for them to get to that point. The package description makes me think this is the kind of thing that could bite end users if it doesn't get verified by someone who can use it (and add changelog entries if there are any breaking changes)?
- The upstream advanced to 1.7 back in April. Since the comments so far suggest this will take some time/prep/effort to validate, I think it makes sense to minimize the odds that someone invests effort in validating 1.4 when it would be better spent validating 1.7?

@Arcanum417 I don't mean this to discourage you from pursuing the change if you still need it. I'm more than happy to reopen it and help ask around for hands to get it moving in the right direction. (I'm also happy to help with the same if you decide to open another PR for this in the near future--just give me a mention.)
