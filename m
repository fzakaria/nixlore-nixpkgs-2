From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.6.3 -> 2.6.4
Date: Fri, 29 Sep 2023 11:30:20 +0000
Message-ID: <258005.c1740741612@nixpkgs.nixlore.dev>
In-Reply-To: <258005@nixpkgs.nixlore.dev>
References: <258005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258005#issuecomment-1740741612
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258005-to-release-23.05 origin/release-23.05
cd .worktree/backport-258005-to-release-23.05
git checkout -b backport-258005-to-release-23.05
ancref=$(git merge-base 88c5afe1535bc94ee275432ac5fcf50dd6579581 a39417a6732cc5d2db0579d4d01a7f1a4f48a408)
git cherry-pick -x $ancref..a39417a6732cc5d2db0579d4d01a7f1a4f48a408
```
