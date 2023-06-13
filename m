From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-wireless-firmware: fix broken firmware symlink
Date: Tue, 13 Jun 2023 17:36:31 +0000
Message-ID: <220590.c1589747838@nixpkgs.nixlore.dev>
In-Reply-To: <220590@nixpkgs.nixlore.dev>
References: <220590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220590#issuecomment-1589747838
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-220590-to-release-23.05 origin/release-23.05
cd .worktree/backport-220590-to-release-23.05
git checkout -b backport-220590-to-release-23.05
ancref=$(git merge-base 419d7f9c8d961c75863897323e67c211559361ec f15d0ecc320439626ae7278ce7250d12efe08d4b)
git cherry-pick -x $ancref..f15d0ecc320439626ae7278ce7250d12efe08d4b
```
