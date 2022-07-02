From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] GNOME updates
Date: Sat, 02 Jul 2022 13:12:53 +0000
Message-ID: <179849.c1172896585@nixpkgs.nixlore.dev>
In-Reply-To: <179849@nixpkgs.nixlore.dev>
References: <179849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179849#issuecomment-1172896585
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179849-to-release-22.05 origin/release-22.05
cd .worktree/backport-179849-to-release-22.05
git checkout -b backport-179849-to-release-22.05
ancref=$(git merge-base 30b9214e6e9531aba3be3c841c375c5f9597d52b e2d48d0ece7aa3033c670f2bcae727e0ed0ae0d7)
git cherry-pick -x $ancref..e2d48d0ece7aa3033c670f2bcae727e0ed0ae0d7
```
