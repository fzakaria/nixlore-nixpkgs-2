From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_signal-desktop:_6.7.0_=E2=86=92_6.9.0,_signal-d?= =?utf-8?q?esktop-beta:_6.8.0-beta.1_=E2=86=92_6.=E2=80=A6?=
Date: Wed, 15 Mar 2023 08:10:29 +0000
Message-ID: <220427.c1469538055@nixpkgs.nixlore.dev>
In-Reply-To: <220427@nixpkgs.nixlore.dev>
References: <220427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220427#issuecomment-1469538055
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220427-to-release-22.11 origin/release-22.11
cd .worktree/backport-220427-to-release-22.11
git checkout -b backport-220427-to-release-22.11
ancref=$(git merge-base 92a9b81a531940fb92143e774315365669e66754 e09b49e6715edadc53aeaec3a3da36ff709d5b03)
git cherry-pick -x $ancref..e09b49e6715edadc53aeaec3a3da36ff709d5b03
```
