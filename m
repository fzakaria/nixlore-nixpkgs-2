From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_510.47.03_=E2=86=92_510.54?=
Date: Tue, 22 Feb 2022 00:20:30 +0000
Message-ID: <160407.c1047315283@nixpkgs.nixlore.dev>
In-Reply-To: <160407@nixpkgs.nixlore.dev>
References: <160407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160407#issuecomment-1047315283
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-160407-to-release-21.11 origin/release-21.11
cd .worktree/backport-160407-to-release-21.11
git checkout -b backport-160407-to-release-21.11
ancref=$(git merge-base fe189ca145eafea4c3d3781037ea4d8c81ce353a 1a044eb0cf4934c30a68f4c19b591e6bab566422)
git cherry-pick -x $ancref..1a044eb0cf4934c30a68f4c19b591e6bab566422
```
