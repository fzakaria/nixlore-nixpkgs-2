From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: 5.13.9 -> 5.13.15
Date: Fri, 10 Sep 2021 08:24:24 +0000
Message-ID: <135939.c916726485@nixpkgs.nixlore.dev>
In-Reply-To: <135939@nixpkgs.nixlore.dev>
References: <135939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135939#issuecomment-916726485
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135939-to-release-21.05 origin/release-21.05
cd .worktree/backport-135939-to-release-21.05
git checkout -b backport-135939-to-release-21.05
ancref=$(git merge-base 854383465fec4ca627e55b0911c6fa2cead1a4eb 2938a58f2d3a9946772c56b1927aea04759b16d2)
git cherry-pick -x $ancref..2938a58f2d3a9946772c56b1927aea04759b16d2
```
