From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: improve documentation
Date: Sun, 06 Aug 2023 10:27:59 +0000
Message-ID: <247384.c1666806510@nixpkgs.nixlore.dev>
In-Reply-To: <247384@nixpkgs.nixlore.dev>
References: <247384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247384#issuecomment-1666806510
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247384-to-release-23.05 origin/release-23.05
cd .worktree/backport-247384-to-release-23.05
git checkout -b backport-247384-to-release-23.05
ancref=$(git merge-base 874e8d8882204fe271fea598ac1781312733933e c7a9f7c13206594136a8bf3b9b8e44b189aab0fc)
git cherry-pick -x $ancref..c7a9f7c13206594136a8bf3b9b8e44b189aab0fc
```
