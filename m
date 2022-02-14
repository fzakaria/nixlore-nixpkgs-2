From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.30.0 -> 5.31.1
Date: Mon, 14 Feb 2022 22:46:07 +0000
Message-ID: <159905.c1039648743@nixpkgs.nixlore.dev>
In-Reply-To: <159905@nixpkgs.nixlore.dev>
References: <159905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159905#issuecomment-1039648743
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159905-to-release-21.11 origin/release-21.11
cd .worktree/backport-159905-to-release-21.11
git checkout -b backport-159905-to-release-21.11
ancref=$(git merge-base 3aa8f90fe9905b11c5acffcd85d902656faf32ce d3ebd7d5256ef6fcffd2c68f64921a124e45056e)
git cherry-pick -x $ancref..d3ebd7d5256ef6fcffd2c68f64921a124e45056e
```
