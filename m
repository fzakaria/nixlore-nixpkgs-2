From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: mark aarch64-darwin as broken instead of a bad platform
Date: Sat, 30 Jul 2022 03:07:16 +0000
Message-ID: <183873.c1200075682@nixpkgs.nixlore.dev>
In-Reply-To: <183873@nixpkgs.nixlore.dev>
References: <183873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183873#issuecomment-1200075682
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-183873-to-release-22.05 origin/release-22.05
cd .worktree/backport-183873-to-release-22.05
git checkout -b backport-183873-to-release-22.05
ancref=$(git merge-base 687b83b03bb46346c2c3ef198350e22657b99681 f42dbbdfe202d764ec85335ee9910e861c49c2d7)
git cherry-pick -x $ancref..f42dbbdfe202d764ec85335ee9910e861c49c2d7
```
