From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-12-29
Date: Thu, 30 Dec 2021 13:51:43 +0000
Message-ID: <152597.c1003038003@nixpkgs.nixlore.dev>
In-Reply-To: <152597@nixpkgs.nixlore.dev>
References: <152597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152597#issuecomment-1003038003
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-152597-to-release-21.05 origin/release-21.05
cd .worktree/backport-152597-to-release-21.05
git checkout -b backport-152597-to-release-21.05
ancref=$(git merge-base 21466e63cc60b229584256eec495171825b0604d 5e8e09d3a3153fbc9e623bc71dc1803d7214fc0a)
git cherry-pick -x $ancref..5e8e09d3a3153fbc9e623bc71dc1803d7214fc0a
```
