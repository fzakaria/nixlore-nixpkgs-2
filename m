From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 26 Mar 2026 04:02:59 +0000
Message-ID: <188086.c4131481480@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4131481480
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the primary concern is maintenance burden, I would be happy to submit a PR [...]

That is the preferred outcome. You will need, though, to explain in your PR in a convincing (hopefully brief, easy to consume) manner:

- How your solution does not (is not expected to) break any existing users (e.g. non-NixOS/FHS users as, from a glance, is the concern with `/usr -> /etc`).
- How your maintenance plan, including promptly addressing potential fallouts later during updates and release cycles, is realistic (e.g. "this shouldn't cause any fallouts because [...]", or "I'm well positioned to react/rebase the patch because [...]", or "we won't have to rebase the patch because I'm confident about getting it upstreamed").
- What the UX for the use-cases discusses in the preceding conversation is like. 

These three items basically amount to saying "I've familiarized myself with all the prior work&discourse and I'm confident I'm competent to make this decision". That's more or less what a maintainer does, in general. We often skip most of these questions when we recognize frequent contributors. The reason this PR has stalled is that, apparently, none of the maintainers, esp. none of the maintainers with commit access, needed this feature bad enough personally to carry out this work.

I'll be honest, I still haven't re-read this thread since more than a year ago. It seems like you have. So yes, maybe you are the person to make this happen?
