From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_thicket:_crystal=5F1=5F0_=E2=86=92_crystal?=
Date: Thu, 14 Oct 2021 22:19:36 +0000
Message-ID: <141663.c943781745@nixpkgs.nixlore.dev>
In-Reply-To: <141663@nixpkgs.nixlore.dev>
References: <141663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141663#issuecomment-943781745
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141663-to-release-21.05 origin/release-21.05
cd .worktree/backport-141663-to-release-21.05
git checkout -b backport-141663-to-release-21.05
ancref=$(git merge-base c254c77513d68256f22014c733d937a5d7554f7d b367ab9ad195ae4ffc6bc2ea39d30e36a59c3939)
git cherry-pick -x $ancref..b367ab9ad195ae4ffc6bc2ea39d30e36a59c3939
```
