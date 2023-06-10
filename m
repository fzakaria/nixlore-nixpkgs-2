From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-browser: 12.0.6 -> 12.0.7
Date: Sat, 10 Jun 2023 05:20:09 +0000
Message-ID: <236848.c1585490555@nixpkgs.nixlore.dev>
In-Reply-To: <236848@nixpkgs.nixlore.dev>
References: <236848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236848#issuecomment-1585490555
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236848-to-release-23.05 origin/release-23.05
cd .worktree/backport-236848-to-release-23.05
git checkout -b backport-236848-to-release-23.05
ancref=$(git merge-base 616f7e6d0ccd960c41e5e4db83812d3cd407059b e04c13a720d1d57d7031b0faeb71bd76912faaa7)
git cherry-pick -x $ancref..e04c13a720d1d57d7031b0faeb71bd76912faaa7
```
