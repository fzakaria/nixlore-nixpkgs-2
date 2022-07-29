From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 11:45:41 +0000
Message-ID: <176557.c1199183733@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1199183733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a fantastic addition.

:pray: 

> Albeit the PR is so large that I cannot imagine anyone seriously reviewing it in full.

It is a lot of stuff, but what may save it is:
 - I've taken great care not to change the logic
 - this has run on hydra to make sure we don't have regressions (successfully, and will do again before merge or after touching the logic again)
 - I prioritize aftercare

> to have a guide how to roughly perform evaluation in your head, because all of the examples read like magic. Right now I would have to dive through code to understand what they actually do and what they evaluate to. I would not be confident at all to start writing my own tests. Maybe a brief documentation of the test framework architecture would be in order, as an introductory subsection.

Except for summarizing the evaluation, I think I might have already improved the situation a bit by touching on what gets evaluated in the matrix option descriptions.
I could still add an explanation of how it evaluates, but that would be a bit too detailed to serve as an introduction I think.

> Ideally you would sit down with someone and watch them using the documentation to write a test on their own, it will reveal the most pressing problems with the explanations.

That would be ideal, but I don't have a lot of budget for this kind of thing yet. Will focus on this for the features (matrix options), but not do the whole test docs.

Fwiw, delaying the code change also has a human cost.
