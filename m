From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.11.3 -> 15.11.5
Date: Fri, 26 May 2023 07:00:36 +0000
Message-ID: <233373.c1563899285@nixpkgs.nixlore.dev>
In-Reply-To: <233373@nixpkgs.nixlore.dev>
References: <233373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233373#issuecomment-1563899285
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-233373-to-release-23.05 origin/release-23.05
cd .worktree/backport-233373-to-release-23.05
git checkout -b backport-233373-to-release-23.05
ancref=$(git merge-base c538b5fc56c57211ba49525bec288c1593284c7b d4602fd3001e8f71743489012d92bc4d84a6d453)
git cherry-pick -x $ancref..d4602fd3001e8f71743489012d92bc4d84a6d453
```
