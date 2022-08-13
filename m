From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexoptix-app: 5.11.0 -> 5.12.1
Date: Sat, 13 Aug 2022 21:32:20 +0000
Message-ID: <186284.c1214225310@nixpkgs.nixlore.dev>
In-Reply-To: <186284@nixpkgs.nixlore.dev>
References: <186284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186284#issuecomment-1214225310
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186284-to-release-22.05 origin/release-22.05
cd .worktree/backport-186284-to-release-22.05
git checkout -b backport-186284-to-release-22.05
ancref=$(git merge-base 4b7dbc98f7175e6ed843393c1013956bb0c89f82 c44293e9da1e16e6f29c262ee3fdf6ca12e3364d)
git cherry-pick -x $ancref..c44293e9da1e16e6f29c262ee3fdf6ca12e3364d
```
