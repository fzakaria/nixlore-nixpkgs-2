From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: port AVR-specific options to "size"
Date: Wed, 26 Oct 2022 11:19:31 +0000
Message-ID: <197853.c1291879016@nixpkgs.nixlore.dev>
In-Reply-To: <197853@nixpkgs.nixlore.dev>
References: <197853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197853#issuecomment-1291879016
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-197853-to-release-22.05 origin/release-22.05
cd .worktree/backport-197853-to-release-22.05
git checkout -b backport-197853-to-release-22.05
ancref=$(git merge-base 91e84c6c86d1a31a62c0c2c7141ad50ce04df840 6e980bc4f34436968218703c0bc648584bf89fbc)
git cherry-pick -x $ancref..6e980bc4f34436968218703c0bc648584bf89fbc
```
