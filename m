From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: bumps (security release)
Date: Sun, 20 Feb 2022 17:36:45 +0000
Message-ID: <161038.c1046286339@nixpkgs.nixlore.dev>
In-Reply-To: <161038@nixpkgs.nixlore.dev>
References: <161038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161038#issuecomment-1046286339
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161038-to-release-21.11 origin/release-21.11
cd .worktree/backport-161038-to-release-21.11
git checkout -b backport-161038-to-release-21.11
ancref=$(git merge-base 98de8579cdf57c490d06460dc3d2ce29b7dadec9 96983152e7b0576dc0d0887a0e5610cffc8fd28e)
git cherry-pick -x $ancref..96983152e7b0576dc0d0887a0e5610cffc8fd28e
```
