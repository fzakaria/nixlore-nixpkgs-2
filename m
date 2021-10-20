From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.2.3337 -> 8.2.3451
Date: Wed, 20 Oct 2021 12:59:47 +0000
Message-ID: <138870.c947641471@nixpkgs.nixlore.dev>
In-Reply-To: <138870@nixpkgs.nixlore.dev>
References: <138870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138870#issuecomment-947641471
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-138870-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-138870-to-staging-21.05
git checkout -b backport-138870-to-staging-21.05
ancref=$(git merge-base f0955beaff44eeb94e4741b79cec1d158d648443 b93b2a2c21f92f85d5d2c047cd1c92e10f1c0ccc)
git cherry-pick -x $ancref..b93b2a2c21f92f85d5d2c047cd1c92e10f1c0ccc
```
