From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-23.05] cups: Apply patch for CVE-2023-32324
Date: Sat, 03 Jun 2023 16:56:00 +0000
Message-ID: <235482.c1575067127@nixpkgs.nixlore.dev>
In-Reply-To: <235482@nixpkgs.nixlore.dev>
References: <235482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235482#issuecomment-1575067127
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-235482-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-235482-to-staging-22.11
git checkout -b backport-235482-to-staging-22.11
ancref=$(git merge-base a60b1e5c4807c6cca1952fefa0a895dc846fdb9b 742a54efe2ad6447384baded0d8cb5a29e5a84df)
git cherry-pick -x $ancref..742a54efe2ad6447384baded0d8cb5a29e5a84df
```
