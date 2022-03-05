From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.40.0 -> 2.41.0
Date: Sat, 05 Mar 2022 14:17:51 +0000
Message-ID: <161204.c1059773224@nixpkgs.nixlore.dev>
In-Reply-To: <161204@nixpkgs.nixlore.dev>
References: <161204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161204#issuecomment-1059773224
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161204-to-release-21.11 origin/release-21.11
cd .worktree/backport-161204-to-release-21.11
git checkout -b backport-161204-to-release-21.11
ancref=$(git merge-base be4fb3e4c25967334e175c1a290a1a0592b1b7fe 626d04ffb0e7567166725b8cff6ec5e6609444eb)
git cherry-pick -x $ancref..626d04ffb0e7567166725b8cff6ec5e6609444eb
```
