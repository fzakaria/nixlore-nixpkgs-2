From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.13.0 -> 1.14.1
Date: Mon, 25 Sep 2023 00:25:47 +0000
Message-ID: <255946.c1732719147@nixpkgs.nixlore.dev>
In-Reply-To: <255946@nixpkgs.nixlore.dev>
References: <255946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255946#issuecomment-1732719147
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255946-to-release-23.05 origin/release-23.05
cd .worktree/backport-255946-to-release-23.05
git checkout -b backport-255946-to-release-23.05
ancref=$(git merge-base e21717896d4afbade366f5bb53b36af6214cdc9c 2a550d8ccddefcd1d2bbf51e5e29e18f9e15e9a1)
git cherry-pick -x $ancref..2a550d8ccddefcd1d2bbf51e5e29e18f9e15e9a1
```
