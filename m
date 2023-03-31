From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redis: 4.5.1 -> 4.5.4
Date: Fri, 31 Mar 2023 21:46:09 +0000
Message-ID: <223831.c1492645108@nixpkgs.nixlore.dev>
In-Reply-To: <223831@nixpkgs.nixlore.dev>
References: <223831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223831#issuecomment-1492645108
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223831-to-release-22.11 origin/release-22.11
cd .worktree/backport-223831-to-release-22.11
git checkout -b backport-223831-to-release-22.11
ancref=$(git merge-base 4e416a8e847057c49e73be37ae8dc4fcdfe9eff8 8113ae720e31119106d296796a3942e175ae3a85)
git cherry-pick -x $ancref..8113ae720e31119106d296796a3942e175ae3a85
```
