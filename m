From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: 3.8.4 -> 3.8.5
Date: Sat, 22 Jul 2023 17:26:55 +0000
Message-ID: <244527.c1646634722@nixpkgs.nixlore.dev>
In-Reply-To: <244527@nixpkgs.nixlore.dev>
References: <244527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244527#issuecomment-1646634722
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-244527-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-244527-to-staging-23.05
git checkout -b backport-244527-to-staging-23.05
ancref=$(git merge-base 6ce03a2dbd383768be1b376e6229a32d38e1a6c0 f56fdf43e464c660e00d443bfc20c213f8118882)
git cherry-pick -x $ancref..f56fdf43e464c660e00d443bfc20c213f8118882
```
