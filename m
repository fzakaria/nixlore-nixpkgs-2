From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.dpdk: remove alias
Date: Sat, 03 Jul 2021 04:13:43 +0000
Message-ID: <129071.c873341751@nixpkgs.nixlore.dev>
In-Reply-To: <129071@nixpkgs.nixlore.dev>
References: <129071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129071#issuecomment-873341751
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129071-to-release-21.05 origin/release-21.05
cd .worktree/backport-129071-to-release-21.05
git checkout -b backport-129071-to-release-21.05
ancref=$(git merge-base 69063eaf6253160ea6e0d8142147b358c6e28ea2 0e82a3269727fb4c8e3d0b71a7048b465b3be8e4)
git cherry-pick -x $ancref..0e82a3269727fb4c8e3d0b71a7048b465b3be8e4
```
