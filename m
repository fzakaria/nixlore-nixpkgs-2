From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.40.0 -> 1.40.1
Date: Sat, 15 Jul 2023 11:07:09 +0000
Message-ID: <241039.c1636737036@nixpkgs.nixlore.dev>
In-Reply-To: <241039@nixpkgs.nixlore.dev>
References: <241039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241039#issuecomment-1636737036
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241039-to-release-23.05 origin/release-23.05
cd .worktree/backport-241039-to-release-23.05
git checkout -b backport-241039-to-release-23.05
ancref=$(git merge-base 370b624cdcb95d860aede9e5d327106d71cf9e93 c49936a20ac67126d9251066d85e0789e9d16cf0)
git cherry-pick -x $ancref..c49936a20ac67126d9251066d85e0789e9d16cf0
```
