From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-9 -> 7.1.1-10
Date: Tue, 23 May 2023 07:01:39 +0000
Message-ID: <233381.c1558655490@nixpkgs.nixlore.dev>
In-Reply-To: <233381@nixpkgs.nixlore.dev>
References: <233381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233381#issuecomment-1558655490
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-233381-to-release-23.05 origin/release-23.05
cd .worktree/backport-233381-to-release-23.05
git checkout -b backport-233381-to-release-23.05
ancref=$(git merge-base 12809622190f94a90ad3e7ed01638b0e7ee23a94 91ede81bc4586f73f4961dae13563e1d33fc5231)
git cherry-pick -x $ancref..91ede81bc4586f73f4961dae13563e1d33fc5231
```
