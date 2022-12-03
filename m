From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.28.0 -> 2.28.1
Date: Sat, 03 Dec 2022 15:49:57 +0000
Message-ID: <204184.c1336186671@nixpkgs.nixlore.dev>
In-Reply-To: <204184@nixpkgs.nixlore.dev>
References: <204184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204184#issuecomment-1336186671
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204184-to-release-22.05 origin/release-22.05
cd .worktree/backport-204184-to-release-22.05
git checkout -b backport-204184-to-release-22.05
ancref=$(git merge-base c2c6c25981df4288a2a989ecb3ff85c21eb2488f 3b0a78f9fe3bd2e02de077bf136e16d825ac2741)
git cherry-pick -x $ancref..3b0a78f9fe3bd2e02de077bf136e16d825ac2741
```
