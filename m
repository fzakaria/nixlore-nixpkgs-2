From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.2 -> 15.7.2
Date: Wed, 11 Jan 2023 03:54:03 +0000
Message-ID: <207127.c1378208329@nixpkgs.nixlore.dev>
In-Reply-To: <207127@nixpkgs.nixlore.dev>
References: <207127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207127#issuecomment-1378208329
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-207127-to-release-22.11 origin/release-22.11
cd .worktree/backport-207127-to-release-22.11
git checkout -b backport-207127-to-release-22.11
ancref=$(git merge-base 38d29cc9cf1862aeaa3cd25f376a6f91237246b6 65b97769d0e178393d7e37eeb0ab9115b067af48)
git cherry-pick -x $ancref..65b97769d0e178393d7e37eeb0ab9115b067af48
```
