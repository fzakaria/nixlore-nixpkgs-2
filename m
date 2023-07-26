From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox: 3.5.4 -> 3.5.6
Date: Wed, 26 Jul 2023 06:49:59 +0000
Message-ID: <244526.c1651080634@nixpkgs.nixlore.dev>
In-Reply-To: <244526@nixpkgs.nixlore.dev>
References: <244526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244526#issuecomment-1651080634
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244526-to-release-23.05 origin/release-23.05
cd .worktree/backport-244526-to-release-23.05
git checkout -b backport-244526-to-release-23.05
ancref=$(git merge-base f7bb884c13d4ceb4cdb71fa59f212e732e1b798a 2cbd486c248371e86d5d24201e5f9b2bb0662fd1)
git cherry-pick -x $ancref..2cbd486c248371e86d5d24201e5f9b2bb0662fd1
```
