From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix test expecting mbedtls 2.28.0
Date: Sat, 03 Dec 2022 15:36:17 +0000
Message-ID: <204283.c1336184328@nixpkgs.nixlore.dev>
In-Reply-To: <204283@nixpkgs.nixlore.dev>
References: <204283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204283#issuecomment-1336184328
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204283-to-release-22.05 origin/release-22.05
cd .worktree/backport-204283-to-release-22.05
git checkout -b backport-204283-to-release-22.05
ancref=$(git merge-base 1fc076154c790324e9b9cc87b53f4872bceb02e1 927aa4b3890fc0e6c92a7ebddf15bf7c95b7a446)
git cherry-pick -x $ancref..927aa4b3890fc0e6c92a7ebddf15bf7c95b7a446
```
