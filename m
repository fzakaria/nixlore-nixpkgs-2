From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.uproot: 5.0.8 -> 5.0.9
Date: Thu, 22 Jun 2023 00:11:36 +0000
Message-ID: <239060.c1601844563@nixpkgs.nixlore.dev>
In-Reply-To: <239060@nixpkgs.nixlore.dev>
References: <239060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239060#issuecomment-1601844563
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239060-to-release-23.05 origin/release-23.05
cd .worktree/backport-239060-to-release-23.05
git checkout -b backport-239060-to-release-23.05
ancref=$(git merge-base faee04a8a407c9bb2f1f370ec1fb45946f936288 8d243a8456b8db04b63074f6aa7b5154720b7098)
git cherry-pick -x $ancref..8d243a8456b8db04b63074f6aa7b5154720b7098
```
