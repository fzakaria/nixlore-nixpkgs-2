From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2305: alpha version for 23.05
Date: Tue, 30 May 2023 10:18:33 +0000
Message-ID: <234896.c1568177127@nixpkgs.nixlore.dev>
In-Reply-To: <234896@nixpkgs.nixlore.dev>
References: <234896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234896#issuecomment-1568177127
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234896-to-release-23.05 origin/release-23.05
cd .worktree/backport-234896-to-release-23.05
git checkout -b backport-234896-to-release-23.05
ancref=$(git merge-base 25ab6e41894b32b6c7b7ce898c760b34e715a0f6 5e64b96a12d3120d0336bdd09afdeeeacf0f44db)
git cherry-pick -x $ancref..5e64b96a12d3120d0336bdd09afdeeeacf0f44db
```
