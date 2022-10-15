From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38: 3.8.14 -> 3.8.15; python37: 3.7.14 -> 3.7.15
Date: Sat, 15 Oct 2022 07:42:46 +0000
Message-ID: <196003.c1279686953@nixpkgs.nixlore.dev>
In-Reply-To: <196003@nixpkgs.nixlore.dev>
References: <196003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196003#issuecomment-1279686953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-196003-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-196003-to-staging-22.05
git checkout -b backport-196003-to-staging-22.05
ancref=$(git merge-base 401e3d57e3b1e6e3b34034886627a55b951017ca 87761da9347020e1beb55cfcb45c73e757715cfa)
git cherry-pick -x $ancref..87761da9347020e1beb55cfcb45c73e757715cfa
```
