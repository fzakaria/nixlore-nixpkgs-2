From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: "no squash merges"
Date: Wed, 07 Dec 2022 01:01:47 +0000
Message-ID: <196153.rc1041642322@nixpkgs.nixlore.dev>
In-Reply-To: <196153.patch.714f94398434@nixpkgs.nixlore.dev>
References: <196153@nixpkgs.nixlore.dev> <196153.patch.714f94398434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196153#discussion_r1041642322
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
> +Useful commands to be comfortable with are `git commit --amend`, `git commit --fixup` and `git rebase -i` (and don't forget that git lets you define aliases!).

IMO fixuping is an advanced concept. A far simpler workflow is to either do ``git ci -p --am`` or ``git ci`` and then rebase via ``git rebase --interactive @~3``.
