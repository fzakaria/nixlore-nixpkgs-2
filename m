From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: disable tests on x86_64-darwin
Date: Mon, 22 Aug 2022 15:21:46 +0000
Message-ID: <187702.c1222509995@nixpkgs.nixlore.dev>
In-Reply-To: <187702@nixpkgs.nixlore.dev>
References: <187702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187702#issuecomment-1222509995
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187702-to-release-22.05 origin/release-22.05
cd .worktree/backport-187702-to-release-22.05
git checkout -b backport-187702-to-release-22.05
ancref=$(git merge-base ecf48ab40297dcb6e38f52c9e27c67eff6d5c0cc 9c59fd919f7eb9ee1756d4773fc5bc4d36c03064)
git cherry-pick -x $ancref..9c59fd919f7eb9ee1756d4773fc5bc4d36c03064
```
