From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.40.1_=E2=86=92_2.40.2?=
Date: Thu, 01 Jun 2023 14:10:40 +0000
Message-ID: <234924.c1572132865@nixpkgs.nixlore.dev>
In-Reply-To: <234924@nixpkgs.nixlore.dev>
References: <234924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234924#issuecomment-1572132865
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-234924-to-release-22.11 origin/release-22.11
cd .worktree/backport-234924-to-release-22.11
git checkout -b backport-234924-to-release-22.11
ancref=$(git merge-base 5521be288c7729e1653baddce52b8450dca1a4f1 b5da7670cf2b014e1a71838e224b9e0879f21715)
git cherry-pick -x $ancref..b5da7670cf2b014e1a71838e224b9e0879f21715
```
