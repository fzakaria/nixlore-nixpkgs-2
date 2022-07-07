From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.52 -> 0.3.54
Date: Thu, 07 Jul 2022 18:53:54 +0000
Message-ID: <179736.c1178077749@nixpkgs.nixlore.dev>
In-Reply-To: <179736@nixpkgs.nixlore.dev>
References: <179736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179736#issuecomment-1178077749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-179736-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-179736-to-staging-22.05
git checkout -b backport-179736-to-staging-22.05
ancref=$(git merge-base 9b45da9a60de2962841923ccdb44c2da7ac89e75 844f03a9dd7ef3e4f1bd3e15d2fac74cafaccac4)
git cherry-pick -x $ancref..844f03a9dd7ef3e4f1bd3e15d2fac74cafaccac4
```
