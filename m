From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 22 Jun 2023 10:07:32 +0000
Message-ID: <234070.c1602369765@nixpkgs.nixlore.dev>
In-Reply-To: <234070@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#issuecomment-1602369765
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234070-to-release-23.05 origin/release-23.05
cd .worktree/backport-234070-to-release-23.05
git checkout -b backport-234070-to-release-23.05
ancref=$(git merge-base 7d9999f2c178882a4656283c12a7501243626bf7 013acf2396f451c73b6cd6b0148df21cbaa4c165)
git cherry-pick -x $ancref..013acf2396f451c73b6cd6b0148df21cbaa4c165
```
