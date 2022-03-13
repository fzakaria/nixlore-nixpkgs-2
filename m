From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/tomcat:_configure_default_group_and_fix_b?= =?utf-8?q?roken_default_package_=E2=80=A6?=
Date: Sun, 13 Mar 2022 20:48:51 +0000
Message-ID: <163716.c1066179501@nixpkgs.nixlore.dev>
In-Reply-To: <163716@nixpkgs.nixlore.dev>
References: <163716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163716#issuecomment-1066179501
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163716-to-release-21.11 origin/release-21.11
cd .worktree/backport-163716-to-release-21.11
git checkout -b backport-163716-to-release-21.11
ancref=$(git merge-base cc49175ed600f46a2e0ca10ba683ceb4de8a891b 86fafe5f5026651ae5139f4880f177b350c8ec83)
git cherry-pick -x $ancref..86fafe5f5026651ae5139f4880f177b350c8ec83
```
