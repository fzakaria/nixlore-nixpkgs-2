From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.3.4-zen1 -> 6.4.1-zen1; linuxKernel.kernels.linux_lqx: 6.3.4-lqx1 -> 6.3.11-lqx2
Date: Sat, 08 Jul 2023 12:03:34 +0000
Message-ID: <240977.c1627186265@nixpkgs.nixlore.dev>
In-Reply-To: <240977@nixpkgs.nixlore.dev>
References: <240977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240977#issuecomment-1627186265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240977-to-release-23.05 origin/release-23.05
cd .worktree/backport-240977-to-release-23.05
git checkout -b backport-240977-to-release-23.05
ancref=$(git merge-base 1dba1fa8a93b00201bc5f358fee86e62498da059 693c5204dc06b66e5a54d70f59c123811449a610)
git cherry-pick -x $ancref..693c5204dc06b66e5a54d70f59c123811449a610
```
