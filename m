From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 6.2.0 -> 6.3.0
Date: Thu, 26 Jan 2023 11:37:56 +0000
Message-ID: <212736.c1404883689@nixpkgs.nixlore.dev>
In-Reply-To: <212736@nixpkgs.nixlore.dev>
References: <212736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212736#issuecomment-1404883689
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212736-to-release-22.11 origin/release-22.11
cd .worktree/backport-212736-to-release-22.11
git checkout -b backport-212736-to-release-22.11
ancref=$(git merge-base 68607705cdf8c559d3216971e154cbe1df29daec ed7ffb0e7801d725285528caac23b9ccb1ef78bc)
git cherry-pick -x $ancref..ed7ffb0e7801d725285528caac23b9ccb1ef78bc
```
