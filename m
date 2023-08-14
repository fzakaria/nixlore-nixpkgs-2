From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 10:13:23 +0000
Message-ID: <245243.rc1293273943@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293273943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -145,32 +261,490 @@ for review, which allows you to sidestep this issue.
> [...]
> +
> +To manually create a backport pull request, follow [the standard pull request process][pr-create], with these notable differences:
> +
> +- Use `release-YY.MM` for the base branch, both for the local branch and the pull request.
> +  > **Warning**
> +  > Do not use the `nixos-YY.MM` branch, that is a branch pointing to the tested release channel commit
> +
> +- Instead of making manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit from the pull request you'd like to backport.

```suggestion
- Instead of manually making and committing the changes, use [`git cherry-pick -x`](https://git-scm.com/docs/git-cherry-pick) for each commit from the pull request you'd like to backport.
```
