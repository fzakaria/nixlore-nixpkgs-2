From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Wed, 22 Sep 2021 12:35:43 +0000
Message-ID: <124157.c924888628@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-924888628
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124157-to-release-21.05 origin/release-21.05
cd .worktree/backport-124157-to-release-21.05
git checkout -b backport-124157-to-release-21.05
ancref=$(git merge-base dcd65ace3c6cbb48511ebc25de5df31cb8483b6a fc5196c2f089e1483429aecd8dff56387a444e6b)
git cherry-pick -x $ancref..fc5196c2f089e1483429aecd8dff56387a444e6b
```
