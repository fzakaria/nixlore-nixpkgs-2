From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernel updates 2022-06-16
Date: Thu, 16 Jun 2022 22:28:02 +0000
Message-ID: <177867.c1158192138@nixpkgs.nixlore.dev>
In-Reply-To: <177867@nixpkgs.nixlore.dev>
References: <177867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177867#issuecomment-1158192138
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-177867-to-release-21.11 origin/release-21.11
cd .worktree/backport-177867-to-release-21.11
git checkout -b backport-177867-to-release-21.11
ancref=$(git merge-base af97e1313dc3d05c22faa9b541e69c6bff02becb fb273f2144f75e0980bc3fd7253ea299eb836905)
git cherry-pick -x $ancref..fb273f2144f75e0980bc3fd7253ea299eb836905
```
