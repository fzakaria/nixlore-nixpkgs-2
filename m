From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: 1.0 -> 1.1
Date: Mon, 08 May 2023 18:19:39 +0000
Message-ID: <230584.c1538832979@nixpkgs.nixlore.dev>
In-Reply-To: <230584@nixpkgs.nixlore.dev>
References: <230584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230584#issuecomment-1538832979
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230584-to-release-22.11 origin/release-22.11
cd .worktree/backport-230584-to-release-22.11
git checkout -b backport-230584-to-release-22.11
ancref=$(git merge-base 884ffbd847e015e0d6cb2767ba72f7e7320bf8ef 42fa5c37039717af4fa0e2536d9b535476d3d2e7)
git cherry-pick -x $ancref..42fa5c37039717af4fa0e2536d9b535476d3d2e7
```
