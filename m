From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: 1.6 -> 1.7
Date: Sat, 23 Sep 2023 17:06:35 +0000
Message-ID: <256877.c1732366260@nixpkgs.nixlore.dev>
In-Reply-To: <256877@nixpkgs.nixlore.dev>
References: <256877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256877#issuecomment-1732366260
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256877-to-release-23.05 origin/release-23.05
cd .worktree/backport-256877-to-release-23.05
git checkout -b backport-256877-to-release-23.05
ancref=$(git merge-base bdaaadf620dd6bb636ba08a02c669b7b036cfb11 98b0ea32097054923b2737c4bdb7cba0a570ee11)
git cherry-pick -x $ancref..98b0ea32097054923b2737c4bdb7cba0a570ee11
```
