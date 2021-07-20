From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-07-19
Date: Tue, 20 Jul 2021 12:35:54 +0000
Message-ID: <130635.c883357529@nixpkgs.nixlore.dev>
In-Reply-To: <130635@nixpkgs.nixlore.dev>
References: <130635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130635#issuecomment-883357529
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130635-to-release-21.05 origin/release-21.05
cd .worktree/backport-130635-to-release-21.05
git checkout -b backport-130635-to-release-21.05
ancref=$(git merge-base 15f88843905ba344fac89cac17f9d9e5fda63731 e87737ca6026c81e81514e447f2a82c7ca56c8a2)
git cherry-pick -x $ancref..e87737ca6026c81e81514e447f2a82c7ca56c8a2
```
