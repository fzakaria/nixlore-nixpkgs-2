From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.10.0->0.11.0
Date: Sun, 20 Aug 2023 08:06:25 +0000
Message-ID: <250214.c1685219372@nixpkgs.nixlore.dev>
In-Reply-To: <250214@nixpkgs.nixlore.dev>
References: <250214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250214#issuecomment-1685219372
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250214-to-release-23.05 origin/release-23.05
cd .worktree/backport-250214-to-release-23.05
git checkout -b backport-250214-to-release-23.05
ancref=$(git merge-base ca3c9ac9f4cdd4bea19f592b32bb59b74ab7d783 72b3452d940a676b6f851b4ce08cb455f4672d3b)
git cherry-pick -x $ancref..72b3452d940a676b6f851b4ce08cb455f4672d3b
```
