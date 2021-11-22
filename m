From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernels 2021-11-21
Date: Mon, 22 Nov 2021 21:39:30 +0000
Message-ID: <146868.c975942488@nixpkgs.nixlore.dev>
In-Reply-To: <146868@nixpkgs.nixlore.dev>
References: <146868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146868#issuecomment-975942488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146868-to-release-21.05 origin/release-21.05
cd .worktree/backport-146868-to-release-21.05
git checkout -b backport-146868-to-release-21.05
ancref=$(git merge-base 1a6840edd017ea52af43bf9308d2e2e2492da0a3 ef17d66328a06fc0720f824feec382c8f0070b6b)
git cherry-pick -x $ancref..ef17d66328a06fc0720f824feec382c8f0070b6b
```
