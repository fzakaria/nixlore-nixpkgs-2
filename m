From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.61.1 -> 5.62.0
Date: Fri, 07 Oct 2022 22:51:45 +0000
Message-ID: <194722.c1272143639@nixpkgs.nixlore.dev>
In-Reply-To: <194722@nixpkgs.nixlore.dev>
References: <194722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194722#issuecomment-1272143639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194722-to-release-22.05 origin/release-22.05
cd .worktree/backport-194722-to-release-22.05
git checkout -b backport-194722-to-release-22.05
ancref=$(git merge-base a66492cf0bb4f2738018cdbb174ad785f4f9b66d 5ccd68f9c013cbd3b72f2d90ed19b271e88249f0)
git cherry-pick -x $ancref..5ccd68f9c013cbd3b72f2d90ed19b271e88249f0
```
