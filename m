From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_signal-desktop:_6.5.1_->_6.6.0,_signal-desktop-?= =?utf-8?q?beta:_6.6.0-beta.1_->_=E2=80=A6?=
Date: Fri, 10 Mar 2023 01:45:09 +0000
Message-ID: <217292.c1463083907@nixpkgs.nixlore.dev>
In-Reply-To: <217292@nixpkgs.nixlore.dev>
References: <217292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217292#issuecomment-1463083907
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-217292-to-release-22.11 origin/release-22.11
cd .worktree/backport-217292-to-release-22.11
git checkout -b backport-217292-to-release-22.11
ancref=$(git merge-base f9afd57302f342f7e72048ea77ed57aef61ffe48 4d547243a283353e7cb1c39fe76efa66f18ecf3c)
git cherry-pick -x $ancref..4d547243a283353e7cb1c39fe76efa66f18ecf3c
```
