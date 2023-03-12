From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_yabridge,_yabridgectl:_5.0.3_=E2=86=92_5.0.4?=
Date: Sun, 12 Mar 2023 14:30:33 +0000
Message-ID: <220546.c1465214464@nixpkgs.nixlore.dev>
In-Reply-To: <220546@nixpkgs.nixlore.dev>
References: <220546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220546#issuecomment-1465214464
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220546-to-release-22.11 origin/release-22.11
cd .worktree/backport-220546-to-release-22.11
git checkout -b backport-220546-to-release-22.11
ancref=$(git merge-base 3a9aec4691d49c98c26626e535236fd933d738dd eb375e844da14210dcb56db0299699cb9e09c4c6)
git cherry-pick -x $ancref..eb375e844da14210dcb56db0299699cb9e09c4c6
```
