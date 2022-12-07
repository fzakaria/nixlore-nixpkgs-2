From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: "no squash merges"
Date: Wed, 07 Dec 2022 00:58:51 +0000
Message-ID: <196153.rc1041640912@nixpkgs.nixlore.dev>
In-Reply-To: <196153.patch.714f94398434@nixpkgs.nixlore.dev>
References: <196153@nixpkgs.nixlore.dev> <196153.patch.714f94398434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196153#discussion_r1041640912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -53,6 +53,10 @@ In addition to writing properly formatted commit messages, it's important to inc
>  
>  For package version upgrades and such a one-line commit message is usually sufficient.
>  
> +We prefer not to use the "squash merge" feature in nixpkgs: in order to keep as much information as possible in the commit history, we expect pull requests to consist of self-contained commits as described above.
> +This means that, after addressing review comments and before the PR is merged, you will sometimes need to rewrite your branch's history and then force-push it with `git push --force-with-lease`.

This reads like people only should do this in the end after all reviews are addressed which could delay merges and then could motivate reviewers to do more squash merges to get the PR merged faster. People that create PRs already often wait multiple weeks for their PRs to be merged and adding another review round trip to ammend and rebase commits will only increase that.

IMO we should motivate people to have the commit history always in a mergeable state when the PR is ready to merge to allow reviewers to merge them as soon as their are no more review commits.
