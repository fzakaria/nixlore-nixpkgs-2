From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.5.3 -> 5.5.4
Date: Mon, 27 Mar 2023 00:03:10 +0000
Message-ID: <223311.c1484282625@nixpkgs.nixlore.dev>
In-Reply-To: <223311@nixpkgs.nixlore.dev>
References: <223311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223311#issuecomment-1484282625
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223311-to-release-22.11 origin/release-22.11
cd .worktree/backport-223311-to-release-22.11
git checkout -b backport-223311-to-release-22.11
ancref=$(git merge-base 6f558d3009c20cd2decc5b36057f78a033a6ff11 3bdb805c5fb70bf30d0db3eb5655fe040e05b335)
git cherry-pick -x $ancref..3bdb805c5fb70bf30d0db3eb5655fe040e05b335
```
