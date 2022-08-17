From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.debugpy:_1.6.2_=E2=86=92_1.6.3?=
Date: Wed, 17 Aug 2022 11:37:33 +0000
Message-ID: <186973.c1217894181@nixpkgs.nixlore.dev>
In-Reply-To: <186973@nixpkgs.nixlore.dev>
References: <186973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186973#issuecomment-1217894181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186973-to-release-22.05 origin/release-22.05
cd .worktree/backport-186973-to-release-22.05
git checkout -b backport-186973-to-release-22.05
ancref=$(git merge-base a07dae92cbc280080ac17ece325e2a56bb91b654 abba1aa01e5aff2e7d216d394d08328ac6a82762)
git cherry-pick -x $ancref..abba1aa01e5aff2e7d216d394d08328ac6a82762
```
