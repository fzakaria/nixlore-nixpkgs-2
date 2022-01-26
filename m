From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mime-types: drop, gentoo replaced it with mailcap, marked for removal
Date: Wed, 26 Jan 2022 16:07:50 +0000
Message-ID: <156082.c1022349305@nixpkgs.nixlore.dev>
In-Reply-To: <156082@nixpkgs.nixlore.dev>
References: <156082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156082#issuecomment-1022349305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since this change causes over 500 rebuilds, do you mind targeting the staging branch
> 
> ```
> # finding the common merge base will avoid pinging all CODEOWNERs
> common=$(git merge-base origin/master origin/staging)
> git rebase --onto=$common HEAD~1 # or however many commits you want to pull
> git push .. ... --force
> ```
> 
> then change the base branch in the github PR from `master` -> `staging`
> 
> See [nixos.org/nixpkgs/manual/#submitting-changes-staging-branch](https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch) for more details on staging branch

That wasn't working because the merge conflict is/was on staging.
