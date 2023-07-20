From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_5: 1.5.6 -> 1.5.7
Date: Thu, 20 Jul 2023 09:24:41 +0000
Message-ID: <244361.c1643582905@nixpkgs.nixlore.dev>
In-Reply-To: <244361@nixpkgs.nixlore.dev>
References: <244361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244361#issuecomment-1643582905
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244361-to-release-23.05 origin/release-23.05
cd .worktree/backport-244361-to-release-23.05
git checkout -b backport-244361-to-release-23.05
ancref=$(git merge-base 2d82894fa1e2d23a22f40275a78bfbb09b92ffde d345ddaf65bbada63057752ebf6f2efa58817db3)
git cherry-pick -x $ancref..d345ddaf65bbada63057752ebf6f2efa58817db3
```
