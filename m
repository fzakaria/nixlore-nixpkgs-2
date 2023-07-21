From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud27: 27.0.0 -> 27.0.1
Date: Fri, 21 Jul 2023 13:16:03 +0000
Message-ID: <244557.c1645570348@nixpkgs.nixlore.dev>
In-Reply-To: <244557@nixpkgs.nixlore.dev>
References: <244557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244557#issuecomment-1645570348
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244557-to-release-23.05 origin/release-23.05
cd .worktree/backport-244557-to-release-23.05
git checkout -b backport-244557-to-release-23.05
ancref=$(git merge-base ebaae879a74f772ecc827d264e37960087a4b182 9167341e3f15eb249608363630cddd02ec740645)
git cherry-pick -x $ancref..9167341e3f15eb249608363630cddd02ec740645
```
