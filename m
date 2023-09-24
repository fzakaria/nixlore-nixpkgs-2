From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.34.115 -> 4.34.120
Date: Sun, 24 Sep 2023 21:28:22 +0000
Message-ID: <257135.c1732673427@nixpkgs.nixlore.dev>
In-Reply-To: <257135@nixpkgs.nixlore.dev>
References: <257135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257135#issuecomment-1732673427
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257135-to-release-23.05 origin/release-23.05
cd .worktree/backport-257135-to-release-23.05
git checkout -b backport-257135-to-release-23.05
ancref=$(git merge-base d3e8006356d89b3b8842622e9234a4e7237afa65 d83fafb0b90fe30966f279d3dc562c8b40f66a49)
git cherry-pick -x $ancref..d83fafb0b90fe30966f279d3dc562c8b40f66a49
```
