From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 16.3.4 -> 16.4.1
Date: Sat, 30 Sep 2023 05:27:07 +0000
Message-ID: <256484.c1741683985@nixpkgs.nixlore.dev>
In-Reply-To: <256484@nixpkgs.nixlore.dev>
References: <256484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256484#issuecomment-1741683985
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256484-to-release-23.05 origin/release-23.05
cd .worktree/backport-256484-to-release-23.05
git checkout -b backport-256484-to-release-23.05
ancref=$(git merge-base 7c190346f14a0dd6bf8c00a32f681de53a598ea7 97196f08cfa9efc07d1b1d3c4fb18b5aca7355eb)
git cherry-pick -x $ancref..97196f08cfa9efc07d1b1d3c4fb18b5aca7355eb
```
