From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-28
Date: Sat, 05 Aug 2023 14:43:25 +0000
Message-ID: <245935.c1666524270@nixpkgs.nixlore.dev>
In-Reply-To: <245935@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935#issuecomment-1666524270
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The numbers on Hydra still look pretty bad, at least 1.5k builds worse than nixpkgs master:
https://hydra.nixos.org/eval/1798274?compare=1798270#tabs-now-fail

I'd say that most of the regressions come from relatively lots of individual failures after updates of python packages.  A few hundred failures come from `python311Packages.rednose`, but that part seems the same as on master so _not_ a priority for this PR.

I'd really hope that we can merge in a better shape within a few days.  Thanks for your help with that.
