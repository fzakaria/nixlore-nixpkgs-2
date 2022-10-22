From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add a script to disable breaking updates
Date: Sat, 22 Oct 2022 19:57:33 +0000
Message-ID: <197248.c1287899117@nixpkgs.nixlore.dev>
In-Reply-To: <197248@nixpkgs.nixlore.dev>
References: <197248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197248#issuecomment-1287899117
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-197248-to-release-22.05 origin/release-22.05
cd .worktree/backport-197248-to-release-22.05
git checkout -b backport-197248-to-release-22.05
ancref=$(git merge-base 4752722090be8e7fd4ecceb12bee492851837d3d c223efc36b39e4b88a5ac4f79dcb95881ed58d18)
git cherry-pick -x $ancref..c223efc36b39e4b88a5ac4f79dcb95881ed58d18
```
