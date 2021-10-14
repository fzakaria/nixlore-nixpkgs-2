From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minetime removal
Date: Thu, 14 Oct 2021 17:46:15 +0000
Message-ID: <141634.c943581289@nixpkgs.nixlore.dev>
In-Reply-To: <141634@nixpkgs.nixlore.dev>
References: <141634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141634#issuecomment-943581289
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141634-to-release-21.05 origin/release-21.05
cd .worktree/backport-141634-to-release-21.05
git checkout -b backport-141634-to-release-21.05
ancref=$(git merge-base 878e198e58ad192954585ec17064ea99b399c20f 48d57557ea2523c9ab355a7d2199b01a5c7646ee)
git cherry-pick -x $ancref..48d57557ea2523c9ab355a7d2199b01a5c7646ee
```
