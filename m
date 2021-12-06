From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ocsigen=5Fderiving:_0.8.1_?= =?utf-8?q?=E2=86=92_0.8.2?=
Date: Mon, 06 Dec 2021 12:52:27 +0000
Message-ID: <147924.c986747000@nixpkgs.nixlore.dev>
In-Reply-To: <147924@nixpkgs.nixlore.dev>
References: <147924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147924#issuecomment-986747000
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-147924-to-release-21.11 origin/release-21.11
cd .worktree/backport-147924-to-release-21.11
git checkout -b backport-147924-to-release-21.11
ancref=$(git merge-base af180d554b5a81878cd030f65a470f56116c7566 1e4148203674f0342f1883e6d87c6e15d843e640)
git cherry-pick -x $ancref..1e4148203674f0342f1883e6d87c6e15d843e640
```
