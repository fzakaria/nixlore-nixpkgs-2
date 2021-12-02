From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.orgPackages: deprecated
Date: Thu, 02 Dec 2021 17:28:50 +0000
Message-ID: <148236.c984841480@nixpkgs.nixlore.dev>
In-Reply-To: <148236@nixpkgs.nixlore.dev>
References: <148236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148236#issuecomment-984841480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-148236-to-release-21.11 origin/release-21.11
cd .worktree/backport-148236-to-release-21.11
git checkout -b backport-148236-to-release-21.11
ancref=$(git merge-base 56cbe42f1668338d05febfbb866e32f2c865609a 932ab304f0b8e3241c1311b9b731d3d330291715)
git cherry-pick -x $ancref..932ab304f0b8e3241c1311b9b731d3d330291715
```
