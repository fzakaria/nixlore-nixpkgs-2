From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.7 -> 1.3.8
Date: Thu, 13 Jul 2023 22:14:46 +0000
Message-ID: <242798.c1634986699@nixpkgs.nixlore.dev>
In-Reply-To: <242798@nixpkgs.nixlore.dev>
References: <242798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242798#issuecomment-1634986699
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-242798-to-release-23.05 origin/release-23.05
cd .worktree/backport-242798-to-release-23.05
git checkout -b backport-242798-to-release-23.05
ancref=$(git merge-base e7c90c1dcbe49094e0cb148dcb108c75647644c2 a8d729f533d6e30920d058efb8aa13e5194af96c)
git cherry-pick -x $ancref..a8d729f533d6e30920d058efb8aa13e5194af96c
```
