From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Kernels 2021-09-03
Date: Fri, 03 Sep 2021 17:00:27 +0000
Message-ID: <136598.c912680105@nixpkgs.nixlore.dev>
In-Reply-To: <136598@nixpkgs.nixlore.dev>
References: <136598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136598#issuecomment-912680105
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136598-to-release-21.05 origin/release-21.05
cd .worktree/backport-136598-to-release-21.05
git checkout -b backport-136598-to-release-21.05
ancref=$(git merge-base 3da1c959408f90cb9299d383e5e48a6b2cf13cb3 6dfc0ee85005e8160ad643f4e7da32ad052b9f92)
git cherry-pick -x $ancref..6dfc0ee85005e8160ad643f4e7da32ad052b9f92
```
