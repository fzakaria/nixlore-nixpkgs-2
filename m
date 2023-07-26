From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 535.54.03 -> 535.86.05
Date: Wed, 26 Jul 2023 19:45:01 +0000
Message-ID: <244181.c1652396140@nixpkgs.nixlore.dev>
In-Reply-To: <244181@nixpkgs.nixlore.dev>
References: <244181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244181#issuecomment-1652396140
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244181-to-release-23.05 origin/release-23.05
cd .worktree/backport-244181-to-release-23.05
git checkout -b backport-244181-to-release-23.05
ancref=$(git merge-base a5f8a0908cd813f159fa4826e637482cca00b18b ac9115761e71b90390cc463040a900aa8567a572)
git cherry-pick -x $ancref..ac9115761e71b90390cc463040a900aa8567a572
```
