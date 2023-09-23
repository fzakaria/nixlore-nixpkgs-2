From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2023-09-23
Date: Sat, 23 Sep 2023 15:59:11 +0000
Message-ID: <256915.c1732348642@nixpkgs.nixlore.dev>
In-Reply-To: <256915@nixpkgs.nixlore.dev>
References: <256915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256915#issuecomment-1732348642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256915-to-release-23.05 origin/release-23.05
cd .worktree/backport-256915-to-release-23.05
git checkout -b backport-256915-to-release-23.05
ancref=$(git merge-base 4199b6014e8d8e211f49ba4ad9108b1358e8296e 21bcf5be49733a878b50bd93f165440eb806d791)
git cherry-pick -x $ancref..21bcf5be49733a878b50bd93f165440eb806d791
```
