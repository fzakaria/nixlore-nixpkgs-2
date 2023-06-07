From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: 2.5.4 -> 2.5.5
Date: Wed, 07 Jun 2023 21:51:07 +0000
Message-ID: <236406.c1581556033@nixpkgs.nixlore.dev>
In-Reply-To: <236406@nixpkgs.nixlore.dev>
References: <236406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236406#issuecomment-1581556033
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-236406-to-release-22.11 origin/release-22.11
cd .worktree/backport-236406-to-release-22.11
git checkout -b backport-236406-to-release-22.11
ancref=$(git merge-base 996dd1c645045ccc40d3cfd77e4d54b948f2e36c c0db854816aaffd0b374e667465c6e3023dc39d6)
git cherry-pick -x $ancref..c0db854816aaffd0b374e667465c6e3023dc39d6
```
