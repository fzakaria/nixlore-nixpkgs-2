From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frugal: 3.16.24 -> 3.16.27
Date: Sat, 09 Sep 2023 19:26:20 +0000
Message-ID: <253985.c1712584011@nixpkgs.nixlore.dev>
In-Reply-To: <253985@nixpkgs.nixlore.dev>
References: <253985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253985#issuecomment-1712584011
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253985-to-release-23.05 origin/release-23.05
cd .worktree/backport-253985-to-release-23.05
git checkout -b backport-253985-to-release-23.05
ancref=$(git merge-base e33e9879e02efe00fb2231d1ac46b19222453689 046eca9a24dd5fed66a93f6187c42182b7ed6c59)
git cherry-pick -x $ancref..046eca9a24dd5fed66a93f6187c42182b7ed6c59
```
