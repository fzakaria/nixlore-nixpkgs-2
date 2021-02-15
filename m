From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Mon, 15 Feb 2021 14:35:19 +0000
Message-ID: <108562.c779261291@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-779261291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should I go about running tests, if at all?

What I meant by "tests" is just running an octave interpreter with those packages available, and testing a few examples from these packages' docs - very manual, not necessarily putting it into the Nix expressions.

> I already have a script that runs tests for all packages that have been installed, but I'm not sure that we want to run tests on all packages specified every time someone creates an new environment with new octave packages.

I agree. Could you perhaps share that script?

> Is there a way to have these tests always be run on hydra, and the end-user can specify if they want to run tests on their package/environment?

Perhaps that would be nice to get done in the future, but it shouldn't block the PR IMO.

------

Besides that, everything looks good to me now :] with the commit history rewritten. I'll test some packages manually at the end of the month and I'll give my approval if all looks well. Thanks for all the hard work @KarlJoad !
