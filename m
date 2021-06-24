From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: 1.7.1 -> 1.7.2
Date: Thu, 24 Jun 2021 06:42:23 +0000
Message-ID: <125997.c867383164@nixpkgs.nixlore.dev>
In-Reply-To: <125997@nixpkgs.nixlore.dev>
References: <125997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125997#issuecomment-867383164
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-125997-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-125997-to-staging-21.05
git checkout -b backport-125997-to-staging-21.05
ancref=$(git merge-base 188793cae0c1758f1b2f5979625aa0860023feee e46a6ab222e5073df1cb6497a60e3aa7a613feba)
git cherry-pick -x $ancref..e46a6ab222e5073df1cb6497a60e3aa7a613feba
```
