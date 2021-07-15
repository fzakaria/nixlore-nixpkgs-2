From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.11 -> 1.20.12
Date: Thu, 15 Jul 2021 17:56:27 +0000
Message-ID: <129812.c880899524@nixpkgs.nixlore.dev>
In-Reply-To: <129812@nixpkgs.nixlore.dev>
References: <129812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129812#issuecomment-880899524
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129812-to-release-21.05 origin/release-21.05
cd .worktree/backport-129812-to-release-21.05
git checkout -b backport-129812-to-release-21.05
ancref=$(git merge-base 70fda407f14bb8fdd75fcd1a2a75b85d7cc403b3 a888c7fb80b460e573abdd83fe462ca3fc6bc988)
git cherry-pick -x $ancref..a888c7fb80b460e573abdd83fe462ca3fc6bc988
```
