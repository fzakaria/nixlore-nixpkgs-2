From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.48.2 -> 1.50.0
Date: Fri, 29 Sep 2023 04:47:21 +0000
Message-ID: <257364.c1740310168@nixpkgs.nixlore.dev>
In-Reply-To: <257364@nixpkgs.nixlore.dev>
References: <257364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257364#issuecomment-1740310168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257364-to-release-23.05 origin/release-23.05
cd .worktree/backport-257364-to-release-23.05
git checkout -b backport-257364-to-release-23.05
ancref=$(git merge-base feea24ea2524937bec4644d6d3e860ed55da8cfc 66c2b22c81f3f2aebf455541a00a063ac9841e9f)
git cherry-pick -x $ancref..66c2b22c81f3f2aebf455541a00a063ac9841e9f
```
