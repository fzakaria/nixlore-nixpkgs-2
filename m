From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 0.18.0 -> 0.19.0
Date: Thu, 13 Jul 2023 13:54:08 +0000
Message-ID: <243142.c1634290008@nixpkgs.nixlore.dev>
In-Reply-To: <243142@nixpkgs.nixlore.dev>
References: <243142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243142#issuecomment-1634290008
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243142-to-release-23.05 origin/release-23.05
cd .worktree/backport-243142-to-release-23.05
git checkout -b backport-243142-to-release-23.05
ancref=$(git merge-base 2de8efefb6ce7f5e4e75bdf57376a96555986841 59bcad89a1e1cb38b437fafbbdb643749a584e56)
git cherry-pick -x $ancref..59bcad89a1e1cb38b437fafbbdb643749a584e56
```
