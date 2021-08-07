From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.32 -> 0.3.33
Date: Sat, 07 Aug 2021 10:51:24 +0000
Message-ID: <132883.c894638590@nixpkgs.nixlore.dev>
In-Reply-To: <132883@nixpkgs.nixlore.dev>
References: <132883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132883#issuecomment-894638590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132883-to-release-21.05 origin/release-21.05
cd .worktree/backport-132883-to-release-21.05
git checkout -b backport-132883-to-release-21.05
ancref=$(git merge-base 9994d6d607a711f45fd62e192fac240c92b41d3e a876500f5db7f7827c14d1d5b195186613c20a29)
git cherry-pick -x $ancref..a876500f5db7f7827c14d1d5b195186613c20a29
```
