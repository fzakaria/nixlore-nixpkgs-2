From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Fix update.pl script for MPS and update
Date: Fri, 06 Aug 2021 20:52:12 +0000
Message-ID: <132043.c894512258@nixpkgs.nixlore.dev>
In-Reply-To: <132043@nixpkgs.nixlore.dev>
References: <132043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132043#issuecomment-894512258
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132043-to-release-21.05 origin/release-21.05
cd .worktree/backport-132043-to-release-21.05
git checkout -b backport-132043-to-release-21.05
ancref=$(git merge-base 540377bc134ef1975ac56d6ad7565bd3e362a1ef 147d36b4748f58d06bb813bd98f7287de82f92e2)
git cherry-pick -x $ancref..147d36b4748f58d06bb813bd98f7287de82f92e2
```
