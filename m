From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.40.1_=E2=86=92_2.40.2?=
Date: Thu, 01 Jun 2023 14:10:55 +0000
Message-ID: <234924.c1572133338@nixpkgs.nixlore.dev>
In-Reply-To: <234924@nixpkgs.nixlore.dev>
References: <234924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234924#issuecomment-1572133338
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234924-to-release-23.05 origin/release-23.05
cd .worktree/backport-234924-to-release-23.05
git checkout -b backport-234924-to-release-23.05
ancref=$(git merge-base 5521be288c7729e1653baddce52b8450dca1a4f1 b5da7670cf2b014e1a71838e224b9e0879f21715)
git cherry-pick -x $ancref..b5da7670cf2b014e1a71838e224b9e0879f21715
```
