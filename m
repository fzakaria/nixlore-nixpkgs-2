From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.4 -> 1.14.5
Date: Wed, 22 Dec 2021 05:37:44 +0000
Message-ID: <149041.c999301198@nixpkgs.nixlore.dev>
In-Reply-To: <149041@nixpkgs.nixlore.dev>
References: <149041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149041#issuecomment-999301198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149041-to-release-21.05 origin/release-21.05
cd .worktree/backport-149041-to-release-21.05
git checkout -b backport-149041-to-release-21.05
ancref=$(git merge-base 3433c9f5c16562321e439c26c820032d785c646b ec3c8d827aa2bd0e1d72bef2764db3364c1a53c3)
git cherry-pick -x $ancref..ec3c8d827aa2bd0e1d72bef2764db3364c1a53c3
```
