From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_scala=5F2=5F12:_2.12.14_=E2=86=92_2.12.15?=
Date: Thu, 16 Sep 2021 13:36:07 +0000
Message-ID: <138006.c920909041@nixpkgs.nixlore.dev>
In-Reply-To: <138006@nixpkgs.nixlore.dev>
References: <138006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138006#issuecomment-920909041
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138006-to-release-21.05 origin/release-21.05
cd .worktree/backport-138006-to-release-21.05
git checkout -b backport-138006-to-release-21.05
ancref=$(git merge-base ddbbf5d80bcee06ff62b0fb53d926e9c8b1174d6 953859d4097a95822dc3c4087c1f4597b267f439)
git cherry-pick -x $ancref..953859d4097a95822dc3c4087c1f4597b267f439
```
