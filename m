From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PHP: Bumps of March 2023
Date: Tue, 21 Mar 2023 06:55:15 +0000
Message-ID: <222253.c1477357187@nixpkgs.nixlore.dev>
In-Reply-To: <222253@nixpkgs.nixlore.dev>
References: <222253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222253#issuecomment-1477357187
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222253-to-release-22.11 origin/release-22.11
cd .worktree/backport-222253-to-release-22.11
git checkout -b backport-222253-to-release-22.11
ancref=$(git merge-base 862746a32f1921a5928062e4b3c4feb055c440be 64362896c88f761a30d4012151e410e1765fbc66)
git cherry-pick -x $ancref..64362896c88f761a30d4012151e410e1765fbc66
```
