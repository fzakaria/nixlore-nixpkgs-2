From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: update
Date: Mon, 25 Sep 2023 21:44:55 +0000
Message-ID: <257106.c1734506956@nixpkgs.nixlore.dev>
In-Reply-To: <257106@nixpkgs.nixlore.dev>
References: <257106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257106#issuecomment-1734506956
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257106-to-release-23.05 origin/release-23.05
cd .worktree/backport-257106-to-release-23.05
git checkout -b backport-257106-to-release-23.05
ancref=$(git merge-base e9c44cb2035879d14ed7fe37b0cb2e59f68228aa db9532dc4495326d2c8a752dee01896942e6bdf3)
git cherry-pick -x $ancref..db9532dc4495326d2c8a752dee01896942e6bdf3
```
