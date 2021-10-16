From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_metals:_0.10.6_=E2=86=92_0.10.7?=
Date: Sat, 16 Oct 2021 18:30:01 +0000
Message-ID: <141893.c944977101@nixpkgs.nixlore.dev>
In-Reply-To: <141893@nixpkgs.nixlore.dev>
References: <141893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141893#issuecomment-944977101
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141893-to-release-21.05 origin/release-21.05
cd .worktree/backport-141893-to-release-21.05
git checkout -b backport-141893-to-release-21.05
ancref=$(git merge-base 21e0cbf97d21688f1b80667a4b42089bcde46eaf 16c505e87e4724a4488c5a1a96316374c6dc3ab3)
git cherry-pick -x $ancref..16c505e87e4724a4488c5a1a96316374c6dc3ab3
```
