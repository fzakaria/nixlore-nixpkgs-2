From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Kernel updates for 2023-06-09
Date: Sat, 10 Jun 2023 21:54:48 +0000
Message-ID: <236849.c1585825947@nixpkgs.nixlore.dev>
In-Reply-To: <236849@nixpkgs.nixlore.dev>
References: <236849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236849#issuecomment-1585825947
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236849-to-release-23.05 origin/release-23.05
cd .worktree/backport-236849-to-release-23.05
git checkout -b backport-236849-to-release-23.05
ancref=$(git merge-base 1924dea2a64dcb1f7ccbb16e9099f98efe3c8f18 f98467021814f4e67732bcb1803a0d5962e2535b)
git cherry-pick -x $ancref..f98467021814f4e67732bcb1803a0d5962e2535b
```
