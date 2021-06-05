From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Kernels 2021-05-26
Date: Sat, 05 Jun 2021 15:07:26 +0000
Message-ID: <123657.c855253081@nixpkgs.nixlore.dev>
In-Reply-To: <123657@nixpkgs.nixlore.dev>
References: <123657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123657#issuecomment-855253081
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-123657-to-release-20.09 origin/release-20.09
cd .worktree/backport-123657-to-release-20.09
git checkout -b backport-123657-to-release-20.09
ancref=$(git merge-base 9613c8c0f38434917e5eafdd3097e749ad6d89e4 1ce119e9bb3ada25ad7f9fcfb7565194a4faffdb)
git cherry-pick -x $ancref..1ce119e9bb3ada25ad7f9fcfb7565194a4faffdb
```
