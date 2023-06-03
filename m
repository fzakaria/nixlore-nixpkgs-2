From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv 1.17.3 -> 1.17.4
Date: Sat, 03 Jun 2023 13:38:38 +0000
Message-ID: <235753.c1574956902@nixpkgs.nixlore.dev>
In-Reply-To: <235753@nixpkgs.nixlore.dev>
References: <235753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235753#issuecomment-1574956902
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235753-to-release-22.11 origin/release-22.11
cd .worktree/backport-235753-to-release-22.11
git checkout -b backport-235753-to-release-22.11
ancref=$(git merge-base 39addc620d1585c4d95246f4e47c83467ae3e62a 79a277061338560b3a8f8619d5c05e0e95e12188)
git cherry-pick -x $ancref..79a277061338560b3a8f8619d5c05e0e95e12188
```
