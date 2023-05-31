From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.4-rc3 -> 6.4-rc4
Date: Wed, 31 May 2023 10:43:22 +0000
Message-ID: <235038.c1569951804@nixpkgs.nixlore.dev>
In-Reply-To: <235038@nixpkgs.nixlore.dev>
References: <235038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235038#issuecomment-1569951804
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235038-to-release-22.11 origin/release-22.11
cd .worktree/backport-235038-to-release-22.11
git checkout -b backport-235038-to-release-22.11
ancref=$(git merge-base 592d4ee6e7220fe480f490631b900b7bd50d3860 5a3f79888df6c2dcbb7892ced7edf6d1e3083fcd)
git cherry-pick -x $ancref..5a3f79888df6c2dcbb7892ced7edf6d1e3083fcd
```
