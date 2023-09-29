From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 6.2.3105.48 -> 6.2.3105.54
Date: Fri, 29 Sep 2023 07:55:13 +0000
Message-ID: <257988.c1740467828@nixpkgs.nixlore.dev>
In-Reply-To: <257988@nixpkgs.nixlore.dev>
References: <257988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257988#issuecomment-1740467828
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257988-to-release-23.05 origin/release-23.05
cd .worktree/backport-257988-to-release-23.05
git checkout -b backport-257988-to-release-23.05
ancref=$(git merge-base 7dc7b559be9877bb0c84a368f2600180823be165 e17ddf9fbcbf2aab4c6977b11c51d668cd4bf33e)
git cherry-pick -x $ancref..e17ddf9fbcbf2aab4c6977b11c51d668cd4bf33e
```
