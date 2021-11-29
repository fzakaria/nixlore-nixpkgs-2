From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pijul:_1.0.0-alpha.55_=E2=86=92_1.0.0-alpha.56?=
Date: Mon, 29 Nov 2021 00:41:25 +0000
Message-ID: <147736.c981195935@nixpkgs.nixlore.dev>
In-Reply-To: <147736@nixpkgs.nixlore.dev>
References: <147736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147736#issuecomment-981195935
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147736-to-release-21.05 origin/release-21.05
cd .worktree/backport-147736-to-release-21.05
git checkout -b backport-147736-to-release-21.05
ancref=$(git merge-base 4a921e5be5251c1faf37aeb4dbd7bbaee82f1dbf b9f6ee2e2f1cde415b610619e154d6b452583460)
git cherry-pick -x $ancref..b9f6ee2e2f1cde415b610619e154d6b452583460
```
