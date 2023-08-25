From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 383 -> 384
Date: Fri, 25 Aug 2023 05:07:05 +0000
Message-ID: <244141.c1692765106@nixpkgs.nixlore.dev>
In-Reply-To: <244141@nixpkgs.nixlore.dev>
References: <244141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244141#issuecomment-1692765106
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-244141-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-244141-to-staging-23.05
git checkout -b backport-244141-to-staging-23.05
ancref=$(git merge-base 06e7a18235e7f9bda0207a0e8018a74d36dca0f9 ba2eae1629ee81ee8fd79c3c224fe189b44bd4fa)
git cherry-pick -x $ancref..ba2eae1629ee81ee8fd79c3c224fe189b44bd4fa
```
