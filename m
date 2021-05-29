From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic{,-polar}: add Nordic-Polar themes to nordic package and remove nordic-polar
Date: Sat, 29 May 2021 01:04:33 +0000
Message-ID: <124584.c850741450@nixpkgs.nixlore.dev>
In-Reply-To: <124584@nixpkgs.nixlore.dev>
References: <124584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124584#issuecomment-850741450
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124584-to-release-21.05 origin/release-21.05
cd .worktree/backport-124584-to-release-21.05
git checkout -b backport-124584-to-release-21.05
ancref=$(git merge-base bcdb2d69bbbdc44c29db36aec72ef36d6d44fc35 cd4de6f15fad8ee04a4fdeaf3310696cae64fca0)
git cherry-pick -x $ancref..cd4de6f15fad8ee04a4fdeaf3310696cae64fca0
```
