From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobox: refactor code
Date: Fri, 22 Sep 2023 18:58:39 +0000
Message-ID: <255697.c1731907415@nixpkgs.nixlore.dev>
In-Reply-To: <255697@nixpkgs.nixlore.dev>
References: <255697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255697#issuecomment-1731907415
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255697-to-release-23.05 origin/release-23.05
cd .worktree/backport-255697-to-release-23.05
git checkout -b backport-255697-to-release-23.05
ancref=$(git merge-base 6a88110984d8bb2653ffe2abb57d18eabf3d7284 c0633919a68a239e71c9ffa281225c92f18e8060)
git cherry-pick -x $ancref..c0633919a68a239e71c9ffa281225c92f18e8060
```
