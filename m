From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: 2020.12.5 -> 2021.05.30
Date: Sun, 06 Jun 2021 19:23:07 +0000
Message-ID: <125632.c855449138@nixpkgs.nixlore.dev>
In-Reply-To: <125632@nixpkgs.nixlore.dev>
References: <125632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125632#issuecomment-855449138
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-20.09
git worktree add -d .worktree/backport-125632-to-staging-20.09 origin/staging-20.09
cd .worktree/backport-125632-to-staging-20.09
git checkout -b backport-125632-to-staging-20.09
ancref=$(git merge-base 0684fb8907906598f524a39338a9f689d698ed35 19f90b99e7451160d3a13a404d5a8194ef60a27a)
git cherry-pick -x $ancref..19f90b99e7451160d3a13a404d5a8194ef60a27a
```
