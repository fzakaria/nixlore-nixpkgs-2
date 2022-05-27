From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python39Packages.numba-scipy: update stale substituteInPlace
Date: Fri, 27 May 2022 19:46:48 +0000
Message-ID: <174152.c1139978668@nixpkgs.nixlore.dev>
In-Reply-To: <174152@nixpkgs.nixlore.dev>
References: <174152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174152#issuecomment-1139978668
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-174152-to-release-22.05 origin/release-22.05
cd .worktree/backport-174152-to-release-22.05
git checkout -b backport-174152-to-release-22.05
ancref=$(git merge-base f2366ef1e27526aeac0be529c214ca125f869059 9b3553d1c4f685c0654a3b8043814eb458f2faa1)
git cherry-pick -x $ancref..9b3553d1c4f685c0654a3b8043814eb458f2faa1
```
