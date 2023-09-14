From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.30.1 -> 6.30.2
Date: Thu, 14 Sep 2023 15:45:01 +0000
Message-ID: <255129.c1719705820@nixpkgs.nixlore.dev>
In-Reply-To: <255129@nixpkgs.nixlore.dev>
References: <255129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255129#issuecomment-1719705820
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255129-to-release-23.05 origin/release-23.05
cd .worktree/backport-255129-to-release-23.05
git checkout -b backport-255129-to-release-23.05
ancref=$(git merge-base c8430909172201d1e24688aeef57d5de624e196d e24efaf742a1db68433706396ae6b8ecf642a3a9)
git cherry-pick -x $ancref..e24efaf742a1db68433706396ae6b8ecf642a3a9
```
