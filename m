From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] docutils: 0.18.1 -> 0.19
Date: Thu, 07 Jul 2022 11:26:29 +0000
Message-ID: <180493.c1177455330@nixpkgs.nixlore.dev>
In-Reply-To: <180493@nixpkgs.nixlore.dev>
References: <180493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180493#issuecomment-1177455330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something went wrong

Observations:

 - `HEAD~1` was the tip of `master`, which hadn't been merged into `staging` yet (as it usually isn't).

 - There's a merge conflict for merging this PR into `staging`; a conflict inherited from `master`.

Potential hypotheses:

 - Bot tried to rebase onto `staging`, which failed, then went ahead to create the PR.
 - Bot had no real reason to use `staging` but did so because of some technical problem

I am not familiar with `r-ryantm`. Just trying to help with information that is currently easiest to retrieve.
