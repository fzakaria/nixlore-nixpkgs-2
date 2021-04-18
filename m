From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 23:56:04 +0000
Message-ID: <119731.c822089022@nixpkgs.nixlore.dev>
In-Reply-To: <119731@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-822089022
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On discourse I said:
> the nixpkgs manual ... is thin on how you’d write a test from scratch or what would be meaningful.

This PR is already a well-scoped stepwise improvement that bites off a big part of `how you'd write a test from scratch`, so I decided to sketch out how I think about `what would be meaningful` in case it helps clarify whether anything is missing or should be shaded differently? I don't want to force a broader scope or gum the PR up, so I'm posting it in the discourse thread: https://discourse.nixos.org/t/contributor-retention/12412/75

The main place I think it intersects with the how-to documentation already in this PR:
- Without a resource covering what to test, I imagine some readers will see the help/version example here as a straightforward example of a test that is good/desirable or at least acceptable. It might be good to drop some breadcrumbs about where it sits on the various scales (Is it just a trivial example that was once acceptable but would get laughed out of PR review these days? Is it the minimum-meaningful test, or all we should aspire until everything is at this level?)
    - If it is trivial, saying so is probably enough. If it is meaningful, a quick high-level note on ~why it's meaningful might be a good stop-gap for orienting people towards appropriate values?
