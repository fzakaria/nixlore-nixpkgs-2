From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 470.42.01 -> 495.29.05
Date: Sat, 16 Oct 2021 20:58:42 +0000
Message-ID: <141685.c945006742@nixpkgs.nixlore.dev>
In-Reply-To: <141685@nixpkgs.nixlore.dev>
References: <141685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141685#issuecomment-945006742
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141685-to-release-21.05 origin/release-21.05
cd .worktree/backport-141685-to-release-21.05
git checkout -b backport-141685-to-release-21.05
ancref=$(git merge-base ee174a27c78d17ebdec215ab7b16a8356382fa10 ee4fedca0bdd3a8e443dfb8682519fc65d8429db)
git cherry-pick -x $ancref..ee4fedca0bdd3a8e443dfb8682519fc65d8429db
```
