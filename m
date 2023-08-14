From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:32:17 +0000
Message-ID: <245243.rc1293708464@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293274590@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293274590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293708464
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -145,32 +261,490 @@ for review, which allows you to sidestep this issue.
> [...]
> +
> +- Instead of making manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit from the pull request you'd like to backport.
> +  Either `git cherry-pick -x <commit>` when the reason for the backport is obvious (such as minor versions, fixes, etc.), otherwise use `git cherry-pick -xe <commit>` to add a reason for the backport to the commit message.
> +  Here is [an example](https://github.com/nixos/nixpkgs/commit/5688c39af5a6c5f3d646343443683da880eaefb8) of this.
> +
> +  > **Warning**
> +  > Ensure the commits exists on the master branch.
> +  > In the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the master pull request.

Fyi this was previously in [`CONTRIBUTING.md#backporting-changes`](https://github.com/NixOS/nixpkgs/blob/25c37880ecac49691bfa4b5dcb3fc89ad80cb5b7/CONTRIBUTING.md#backporting-changes), a section that was partially [duplicated in the manual](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches)!
