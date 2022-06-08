From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_coqPackages.coq-elpi:_1.13.0_=E2=86=92_1.14.0?=
Date: Wed, 08 Jun 2022 08:59:22 +0000
Message-ID: <176696.c1149649611@nixpkgs.nixlore.dev>
In-Reply-To: <176696@nixpkgs.nixlore.dev>
References: <176696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176696#issuecomment-1149649611
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176696-to-release-22.05 origin/release-22.05
cd .worktree/backport-176696-to-release-22.05
git checkout -b backport-176696-to-release-22.05
ancref=$(git merge-base 71153a85f7a8e1ed437d91eab3e44343e511408e 1fba72b799b56534d74a2738c921d6963f692a72)
git cherry-pick -x $ancref..1fba72b799b56534d74a2738c921d6963f692a72
```
