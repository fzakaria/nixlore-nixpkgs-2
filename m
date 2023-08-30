From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.46.6.1 -> 0.46.7
Date: Wed, 30 Aug 2023 10:54:12 +0000
Message-ID: <248698.c1698936762@nixpkgs.nixlore.dev>
In-Reply-To: <248698@nixpkgs.nixlore.dev>
References: <248698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248698#issuecomment-1698936762
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248698-to-release-23.05 origin/release-23.05
cd .worktree/backport-248698-to-release-23.05
git checkout -b backport-248698-to-release-23.05
ancref=$(git merge-base e2fdf4411b157997e38bc1569cd0e631afb11de5 c2cd085fec1f649189491c8dffc1c30e00cd9b39)
git cherry-pick -x $ancref..c2cd085fec1f649189491c8dffc1c30e00cd9b39
```
