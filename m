From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add some missing dependencies
Date: Sun, 13 Aug 2023 06:10:30 +0000
Message-ID: <238645.c1676245433@nixpkgs.nixlore.dev>
In-Reply-To: <238645@nixpkgs.nixlore.dev>
References: <238645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238645#issuecomment-1676245433
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238645-to-release-23.05 origin/release-23.05
cd .worktree/backport-238645-to-release-23.05
git checkout -b backport-238645-to-release-23.05
ancref=$(git merge-base 89370cc2b55666b47c5cce1f23d3bfa5124b39de dc958682e9342d32d8f587977f8a33a6747fdb2a)
git cherry-pick -x $ancref..dc958682e9342d32d8f587977f8a33a6747fdb2a
```
