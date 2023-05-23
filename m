From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.151 -> 0.0.154
Date: Tue, 23 May 2023 07:33:27 +0000
Message-ID: <233539.c1558699270@nixpkgs.nixlore.dev>
In-Reply-To: <233539@nixpkgs.nixlore.dev>
References: <233539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233539#issuecomment-1558699270
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233539-to-release-22.11 origin/release-22.11
cd .worktree/backport-233539-to-release-22.11
git checkout -b backport-233539-to-release-22.11
ancref=$(git merge-base b956863fd33aeb2419bc3bc88339c81512653f39 3869deb3ab7e12478e09ddabfda2059684c17249)
git cherry-pick -x $ancref..3869deb3ab7e12478e09ddabfda2059684c17249
```
