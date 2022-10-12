From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Wed, 12 Oct 2022 14:19:51 +0000
Message-ID: <192185.c1276260734@nixpkgs.nixlore.dev>
In-Reply-To: <192185@nixpkgs.nixlore.dev>
References: <192185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192185#issuecomment-1276260734
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192185-to-release-22.05 origin/release-22.05
cd .worktree/backport-192185-to-release-22.05
git checkout -b backport-192185-to-release-22.05
ancref=$(git merge-base d3270d6b32c6a5404c2429e20ab75969d8376d1d 60b61935ad6be949e4272429653299e1529b2e18)
git cherry-pick -x $ancref..60b61935ad6be949e4272429653299e1529b2e18
```
