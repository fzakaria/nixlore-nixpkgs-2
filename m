From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_keybase{-gui}:_6.0.2_=E2=86=92_6.2.2?=
Date: Tue, 26 Sep 2023 22:26:33 +0000
Message-ID: <257179.c1736388024@nixpkgs.nixlore.dev>
In-Reply-To: <257179@nixpkgs.nixlore.dev>
References: <257179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257179#issuecomment-1736388024
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257179-to-release-23.05 origin/release-23.05
cd .worktree/backport-257179-to-release-23.05
git checkout -b backport-257179-to-release-23.05
ancref=$(git merge-base 0a017f947fc9a060bfdd79a8e885f1d54fd8a592 d496fdaf2a62b3441d316163838485bf7e4d798d)
git cherry-pick -x $ancref..d496fdaf2a62b3441d316163838485bf7e4d798d
```
