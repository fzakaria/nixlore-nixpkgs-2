From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.4.11 -> 1.4.13
Date: Sun, 17 Sep 2023 01:40:36 +0000
Message-ID: <255434.c1722363379@nixpkgs.nixlore.dev>
In-Reply-To: <255434@nixpkgs.nixlore.dev>
References: <255434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255434#issuecomment-1722363379
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255434-to-release-23.05 origin/release-23.05
cd .worktree/backport-255434-to-release-23.05
git checkout -b backport-255434-to-release-23.05
ancref=$(git merge-base 8d4d4502b3e7f0ec8626d0e6f8adf43352e2a6a1 91eef22a13102cb00047803c1139d34002039afc)
git cherry-pick -x $ancref..91eef22a13102cb00047803c1139d34002039afc
```
