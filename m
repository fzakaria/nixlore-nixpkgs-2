From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 108.0.5359.99 -> 108.0.5359.125
Date: Thu, 15 Dec 2022 21:49:15 +0000
Message-ID: <206220.c1353750943@nixpkgs.nixlore.dev>
In-Reply-To: <206220@nixpkgs.nixlore.dev>
References: <206220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206220#issuecomment-1353750943
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-206220-to-release-22.05 origin/release-22.05
cd .worktree/backport-206220-to-release-22.05
git checkout -b backport-206220-to-release-22.05
ancref=$(git merge-base 7634c3250b6870e76f2e611cb95b72392add9aef 9adfad5eaab1f4a0b544fbd33e11c10c1b195854)
git cherry-pick -x $ancref..9adfad5eaab1f4a0b544fbd33e11c10c1b195854
```
