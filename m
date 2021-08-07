From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: add inputs for E2BE support
Date: Sat, 07 Aug 2021 10:43:24 +0000
Message-ID: <132979.c894637778@nixpkgs.nixlore.dev>
In-Reply-To: <132979@nixpkgs.nixlore.dev>
References: <132979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132979#issuecomment-894637778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132979-to-release-21.05 origin/release-21.05
cd .worktree/backport-132979-to-release-21.05
git checkout -b backport-132979-to-release-21.05
ancref=$(git merge-base 75c787a4f05b9ae2f82201a68eef6e36f65b1de8 d1095989db3779ffcc6b5a93300a43621ba6e102)
git cherry-pick -x $ancref..d1095989db3779ffcc6b5a93300a43621ba6e102
```
