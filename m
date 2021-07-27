From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Kernels 2021-05-26
Date: Tue, 27 Jul 2021 11:51:05 +0000
Message-ID: <123657.c887446824@nixpkgs.nixlore.dev>
In-Reply-To: <123657@nixpkgs.nixlore.dev>
References: <123657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123657#issuecomment-887446824
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-123657-to-release-21.05 origin/release-21.05
cd .worktree/backport-123657-to-release-21.05
git checkout -b backport-123657-to-release-21.05
ancref=$(git merge-base 9613c8c0f38434917e5eafdd3097e749ad6d89e4 1ce119e9bb3ada25ad7f9fcfb7565194a4faffdb)
git cherry-pick -x $ancref..1ce119e9bb3ada25ad7f9fcfb7565194a4faffdb
```
