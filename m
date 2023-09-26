From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 116.0.3-1 -> 117.0.1-1
Date: Tue, 26 Sep 2023 15:06:37 +0000
Message-ID: <257348.c1735735174@nixpkgs.nixlore.dev>
In-Reply-To: <257348@nixpkgs.nixlore.dev>
References: <257348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257348#issuecomment-1735735174
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257348-to-release-23.05 origin/release-23.05
cd .worktree/backport-257348-to-release-23.05
git checkout -b backport-257348-to-release-23.05
ancref=$(git merge-base a0d332ad7f2fbf11c37d141cb3c1ce3196d84b80 b73f61061c77481ad5ee84eded5551b4d00961f0)
git cherry-pick -x $ancref..b73f61061c77481ad5ee84eded5551b4d00961f0
```
