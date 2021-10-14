From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mint:_crystal=5F1=5F0_=E2=86=92_crystal?=
Date: Thu, 14 Oct 2021 22:47:57 +0000
Message-ID: <141666.c943798445@nixpkgs.nixlore.dev>
In-Reply-To: <141666@nixpkgs.nixlore.dev>
References: <141666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141666#issuecomment-943798445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141666-to-release-21.05 origin/release-21.05
cd .worktree/backport-141666-to-release-21.05
git checkout -b backport-141666-to-release-21.05
ancref=$(git merge-base cb6276e917fb62c3fdb542cee648596642257cbe 12a2ef34b5097dd89ee2966effd970ecbbdd7f8b)
git cherry-pick -x $ancref..12a2ef34b5097dd89ee2966effd970ecbbdd7f8b
```
