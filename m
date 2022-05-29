From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CONTRIBUTING.md: simplify rebasing instructions
Date: Sun, 29 May 2022 20:14:27 +0000
Message-ID: <175352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175352
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the instructions easier to remember (and type) using the `git rebase --onto A...B` syntax to find the merge base between A and B (which has been in git for at least 10 years).

We also assume that the merge base between staging and master is also the merge base between staging and the current branch (since it is based on master)

Also, giving master as the `<upstream>` branch makes git consider the commits in the current branch that are not in master, so there's no need to compute the merge base between master and the current branch.

In the same spirit of discouraging copy-and-paste, use a placeholder name for the current branch instead of `$(git branch --show-current)`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175352
base-commit: 260ed44242cfba14b9fa53fb93d2aa7d1538388d
