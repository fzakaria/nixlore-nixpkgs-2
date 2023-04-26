From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.10.2 -> 15.11.0
Date: Wed, 26 Apr 2023 15:34:22 +0000
Message-ID: <227258.c1523627314@nixpkgs.nixlore.dev>
In-Reply-To: <227258@nixpkgs.nixlore.dev>
References: <227258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227258#issuecomment-1523627314
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227258-to-release-22.11 origin/release-22.11
cd .worktree/backport-227258-to-release-22.11
git checkout -b backport-227258-to-release-22.11
ancref=$(git merge-base 414e10385a7682218eb123066199dacfc1ed082d 59f1381e35c13691b80c00a8bbd5ad8ca79f2081)
git cherry-pick -x $ancref..59f1381e35c13691b80c00a8bbd5ad8ca79f2081
```
