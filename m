From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2022-12-02
Date: Sat, 03 Dec 2022 08:21:07 +0000
Message-ID: <204169.c1336112191@nixpkgs.nixlore.dev>
In-Reply-To: <204169@nixpkgs.nixlore.dev>
References: <204169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204169#issuecomment-1336112191
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204169-to-release-22.05 origin/release-22.05
cd .worktree/backport-204169-to-release-22.05
git checkout -b backport-204169-to-release-22.05
ancref=$(git merge-base a8db492934bd85e87ff1e7c814e8271c846b3f26 b9a4991020b229e700fd8d7443f10befdc4dd9ce)
git cherry-pick -x $ancref..b9a4991020b229e700fd8d7443f10befdc4dd9ce
```
