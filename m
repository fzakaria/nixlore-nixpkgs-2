From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_shards:_0.15_=E2=86=92_0.16?=
Date: Thu, 14 Oct 2021 22:49:14 +0000
Message-ID: <141662.c943800850@nixpkgs.nixlore.dev>
In-Reply-To: <141662@nixpkgs.nixlore.dev>
References: <141662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141662#issuecomment-943800850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141662-to-release-21.05 origin/release-21.05
cd .worktree/backport-141662-to-release-21.05
git checkout -b backport-141662-to-release-21.05
ancref=$(git merge-base c254c77513d68256f22014c733d937a5d7554f7d 4e2085f338e183ca0e24a3d13308bf9ffaf15532)
git cherry-pick -x $ancref..4e2085f338e183ca0e24a3d13308bf9ffaf15532
```
