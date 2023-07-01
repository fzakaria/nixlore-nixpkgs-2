From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages: use `pkgs` fix point for package set aliases
Date: Sat, 01 Jul 2023 09:57:33 +0000
Message-ID: <240504.c1615816916@nixpkgs.nixlore.dev>
In-Reply-To: <240504@nixpkgs.nixlore.dev>
References: <240504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240504#issuecomment-1615816916
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240504-to-release-23.05 origin/release-23.05
cd .worktree/backport-240504-to-release-23.05
git checkout -b backport-240504-to-release-23.05
ancref=$(git merge-base 91d311b9887677def5e22211c0e2f8d24b9a1829 7fb3d620d19f31204fdae04315b0f22e5941f6b6)
git cherry-pick -x $ancref..7fb3d620d19f31204fdae04315b0f22e5941f6b6
```
