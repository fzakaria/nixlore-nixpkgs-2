From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2305: finalize the release notes
Date: Wed, 31 May 2023 11:43:46 +0000
Message-ID: <235183.c1570034946@nixpkgs.nixlore.dev>
In-Reply-To: <235183@nixpkgs.nixlore.dev>
References: <235183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235183#issuecomment-1570034946
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-235183-to-release-23.05 origin/release-23.05
cd .worktree/backport-235183-to-release-23.05
git checkout -b backport-235183-to-release-23.05
ancref=$(git merge-base a11d4f9867c1dcb4363b358ace5ea931696ecd90 a17e3e356a2cb70bb167f3d2fcba9e6155894f09)
git cherry-pick -x $ancref..a17e3e356a2cb70bb167f3d2fcba9e6155894f09
```
