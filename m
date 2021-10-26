From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 470.74 -> 495.44
Date: Tue, 26 Oct 2021 20:05:38 +0000
Message-ID: <143028.c952282435@nixpkgs.nixlore.dev>
In-Reply-To: <143028@nixpkgs.nixlore.dev>
References: <143028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143028#issuecomment-952282435
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143028-to-release-21.05 origin/release-21.05
cd .worktree/backport-143028-to-release-21.05
git checkout -b backport-143028-to-release-21.05
ancref=$(git merge-base 12bdbdd4d17dfe678b2812611b48bbff07e0e206 8a667bea3e2df67a7014d6963b75d10586627646)
git cherry-pick -x $ancref..8a667bea3e2df67a7014d6963b75d10586627646
```
