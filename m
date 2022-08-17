From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_zynaddsubfx:_3.0.5_=E2=86=92_3.0.6?=
Date: Wed, 17 Aug 2022 14:48:49 +0000
Message-ID: <185159.c1218113773@nixpkgs.nixlore.dev>
In-Reply-To: <185159@nixpkgs.nixlore.dev>
References: <185159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185159#issuecomment-1218113773
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185159-to-release-22.05 origin/release-22.05
cd .worktree/backport-185159-to-release-22.05
git checkout -b backport-185159-to-release-22.05
ancref=$(git merge-base 45ece7b52aca1eb95d4eb06ad2f8277ad2323923 1c395dbabe0bef15698c10959b82752f29facbdf)
git cherry-pick -x $ancref..1c395dbabe0bef15698c10959b82752f29facbdf
```
