From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pijul:_1.0.0-alpha.50_=E2=86=92_1.0.0-alpha.52?=
Date: Tue, 13 Jul 2021 20:58:40 +0000
Message-ID: <130109.c879397942@nixpkgs.nixlore.dev>
In-Reply-To: <130109@nixpkgs.nixlore.dev>
References: <130109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130109#issuecomment-879397942
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130109-to-release-21.05 origin/release-21.05
cd .worktree/backport-130109-to-release-21.05
git checkout -b backport-130109-to-release-21.05
ancref=$(git merge-base 4036bb94c78329292ef44c233bb42da40b8bd4d2 4a30039b2754b840591f4ea4f3a8f8b5578993f7)
git cherry-pick -x $ancref..4a30039b2754b840591f4ea4f3a8f8b5578993f7
```
