From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 106.0b9 -> 107.0b5
Date: Thu, 27 Oct 2022 14:07:12 +0000
Message-ID: <196724.c1293580389@nixpkgs.nixlore.dev>
In-Reply-To: <196724@nixpkgs.nixlore.dev>
References: <196724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196724#issuecomment-1293580389
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196724-to-release-22.05 origin/release-22.05
cd .worktree/backport-196724-to-release-22.05
git checkout -b backport-196724-to-release-22.05
ancref=$(git merge-base dd4897bda9595bc59f18feb85e90665052257d13 0d93ef82bbd1c8ba2e80050cc17ff04baff2d3f5)
git cherry-pick -x $ancref..0d93ef82bbd1c8ba2e80050cc17ff04baff2d3f5
```
