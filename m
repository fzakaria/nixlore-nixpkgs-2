From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca: 42.2 -> 42.3
Date: Fri, 08 Jul 2022 14:28:36 +0000
Message-ID: <180673.c1179053262@nixpkgs.nixlore.dev>
In-Reply-To: <180673@nixpkgs.nixlore.dev>
References: <180673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180673#issuecomment-1179053262
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180673-to-release-22.05 origin/release-22.05
cd .worktree/backport-180673-to-release-22.05
git checkout -b backport-180673-to-release-22.05
ancref=$(git merge-base 42100e31bfa5ad169e7bc7356ad83fe9f817e34e 9e5088a24138561dd9d075b11d0030e0cf05d800)
git cherry-pick -x $ancref..9e5088a24138561dd9d075b11d0030e0cf05d800
```
