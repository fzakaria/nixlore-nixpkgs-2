From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mill:_0.10.3_=E2=86=92_0.10.4?=
Date: Mon, 06 Jun 2022 00:41:52 +0000
Message-ID: <176326.c1146922066@nixpkgs.nixlore.dev>
In-Reply-To: <176326@nixpkgs.nixlore.dev>
References: <176326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176326#issuecomment-1146922066
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176326-to-release-21.11 origin/release-21.11
cd .worktree/backport-176326-to-release-21.11
git checkout -b backport-176326-to-release-21.11
ancref=$(git merge-base 8ea209dfe3a9981f8186f976fc9bfaa075ece2c6 ceb01c3d4810127b6330077ab336fe3f1bfa65bd)
git cherry-pick -x $ancref..ceb01c3d4810127b6330077ab336fe3f1bfa65bd
```
