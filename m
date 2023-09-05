From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Tue, 05 Sep 2023 18:26:13 +0000
Message-ID: <249665.c1707109663@nixpkgs.nixlore.dev>
In-Reply-To: <249665@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#issuecomment-1707109663
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249665-to-release-23.05 origin/release-23.05
cd .worktree/backport-249665-to-release-23.05
git checkout -b backport-249665-to-release-23.05
ancref=$(git merge-base ed3a048c565e88987977a9d7a99cb2608e8e7ce6 f0cd6223f7bbfd714cac8194e982d85b54a4d7a0)
git cherry-pick -x $ancref..f0cd6223f7bbfd714cac8194e982d85b54a4d7a0
```
