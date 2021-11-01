From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.4 -> 1.14.6
Date: Mon, 01 Nov 2021 22:55:19 +0000
Message-ID: <140303.c956810757@nixpkgs.nixlore.dev>
In-Reply-To: <140303@nixpkgs.nixlore.dev>
References: <140303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140303#issuecomment-956810757
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140303-to-release-21.05 origin/release-21.05
cd .worktree/backport-140303-to-release-21.05
git checkout -b backport-140303-to-release-21.05
ancref=$(git merge-base 040ddaf3b00e7df253f342c1bbc07c5df060c12a 805cb8341840e06a6a127fc013ac6a1798032717)
git cherry-pick -x $ancref..805cb8341840e06a6a127fc013ac6a1798032717
```
