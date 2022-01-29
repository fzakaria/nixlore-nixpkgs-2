From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.3.1 -> 1.3.2
Date: Sat, 29 Jan 2022 14:02:23 +0000
Message-ID: <157172.c1024917647@nixpkgs.nixlore.dev>
In-Reply-To: <157172@nixpkgs.nixlore.dev>
References: <157172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157172#issuecomment-1024917647
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157172-to-release-21.11 origin/release-21.11
cd .worktree/backport-157172-to-release-21.11
git checkout -b backport-157172-to-release-21.11
ancref=$(git merge-base c6fb6e0a63b657c822d34756ac20893076da34bb e9c56180a6bdcdf2d8e0ef2fecb5f8493917f61b)
git cherry-pick -x $ancref..e9c56180a6bdcdf2d8e0ef2fecb5f8493917f61b
```
