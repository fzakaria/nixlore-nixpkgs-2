From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-unwrapped: add wrapGAppsHook to fix #120070
Date: Fri, 23 Jul 2021 08:45:58 +0000
Message-ID: <130226.c885492965@nixpkgs.nixlore.dev>
In-Reply-To: <130226@nixpkgs.nixlore.dev>
References: <130226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130226#issuecomment-885492965
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130226-to-release-21.05 origin/release-21.05
cd .worktree/backport-130226-to-release-21.05
git checkout -b backport-130226-to-release-21.05
ancref=$(git merge-base b466d6c702867f6a3844db58dd4da6298a1df25c 74af8f2d6b62bf4fa504189f68a24b3cb4a361a3)
git cherry-pick -x $ancref..74af8f2d6b62bf4fa504189f68a24b3cb4a361a3
```
