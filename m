From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Thu, 04 Aug 2022 03:36:53 +0000
Message-ID: <183949.c1204717907@nixpkgs.nixlore.dev>
In-Reply-To: <183949@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#issuecomment-1204717907
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-183949-to-release-22.05 origin/release-22.05
cd .worktree/backport-183949-to-release-22.05
git checkout -b backport-183949-to-release-22.05
ancref=$(git merge-base 0e0cc471928c9f20253b5c02ccab0829315e66b1 c9186a15a535106fe63b07ee4d9366f1a68e8966)
git cherry-pick -x $ancref..c9186a15a535106fe63b07ee4d9366f1a68e8966
```
