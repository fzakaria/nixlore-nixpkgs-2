From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Sat, 29 May 2021 01:27:02 +0000
Message-ID: <121433.c850745078@nixpkgs.nixlore.dev>
In-Reply-To: <121433@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#issuecomment-850745078
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-121433-to-release-20.09 origin/release-20.09
cd .worktree/backport-121433-to-release-20.09
git checkout -b backport-121433-to-release-20.09
ancref=$(git merge-base bcdb2d69bbbdc44c29db36aec72ef36d6d44fc35 e79342a712b375b1d0731fcf1acef9d2ab1ce069)
git cherry-pick -x $ancref..e79342a712b375b1d0731fcf1acef9d2ab1ce069
```
