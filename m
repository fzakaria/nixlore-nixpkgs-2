From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Tue, 07 Jul 2020 22:06:08 +0000
Message-ID: <91662.c655160869@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-655160869
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I do nix-build, it runs the tests (and fails on some). I can't find any special upstream instructions on how to do the tests. I tried pytest, it doesn't do anything either. Do you know how to run the tests?

Its possible the tests are run by some hook, not by `setuptoolsCheckPhase`. Unfortunately its far from trivial to actually reproduce a `nix build` in a `nix-shell`. Anyway, your actual issue seems to be the test failure, with which I cannot help you.

> I think I disagree, if I understood the PR workflow correctly. I need help on this PR because I'm stuck.

Help on stuck PRs is not quite the intention behind `needs_reviewer`/`awaiting_reviewer`. You usually need very specific expertise there, while marvin will just assign you any reviewer. If you're having some specific issue, its better to ping specific people you think might be able to help. You have already tried that, unfortunately @jonringer basically single-handedly reviews all nixpkgs PRs (slight exaggeration) and probably receives a flood of notifications where some inevitably get lost.

I suggest you either
- try to identify someone else who might be able to help out (`git shortlog -n` is often helpful)
- nag jonringer every now and then until he notices or tells you that he can't help you
- post in https://discourse.nixos.org/t/prs-in-distress/3604/ (though pining people directly probably has a higher chance of success).

In a case like this it might also make sense to ask upstream. Sorry that I can't be of more help.
