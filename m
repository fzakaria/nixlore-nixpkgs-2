From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-template: Move contributor instructions to CONTRIBUTING.md
Date: Fri, 16 Jun 2023 14:06:24 +0000
Message-ID: <238019.c1594739608@nixpkgs.nixlore.dev>
In-Reply-To: <238019@nixpkgs.nixlore.dev>
References: <238019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238019#issuecomment-1594739608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most of the tests should get run by the CI, the contributor shouldn't need to run them locally
> (but may want to, so we should point out they exist and how to use them in the contributing guidelines)
> 
> which is to say, anyone reviewing a PR will know these tests get run because CI does so
> and the contributor saying they already did so adds no value to the reviewer

Best case is that ofBorg builds the package attributes mentioned in the commit message. Worst cases span from nothing being built, because an alias was given, or CI failures get ignored. 

Some attributes of course have a nixos test attached, and that is great. Most attributes don't, and it might not be feasible to make that happen. Starting some executable and interacting with it is still the most valuable test scenario for most packages.

> whether release notes have been added should be obvious from the diff
> so a checkbox for that serves primarily as a reminder to write release notes
> (still very valuable!)

I agree, that we could structure the PR template better, but note that it also serves as a checklist for the reviewing party, to make sure we don't forget basic things along the way.

> what tests did the contributor perform that aren't performed by the CI (manual checks, nixpkgs-review?)

I very often see PRs that come without any checkbox or description or motivation, and that bothers me, because it implies that basic due diligence wasn't done.

Anyway, I'm not opposed to trimming and/or reformatting the PR template to something that makes people want to interact with it more. But simply trimming it, with the argument that lots of things in it are implicit doesn't agree with me with respect to the current review situation.
