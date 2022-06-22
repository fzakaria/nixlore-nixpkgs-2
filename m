From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: fix vulnerabilities or mark insecure
Date: Wed, 22 Jun 2022 13:11:42 +0000
Message-ID: <178394.c1163079675@nixpkgs.nixlore.dev>
In-Reply-To: <178394@nixpkgs.nixlore.dev>
References: <178394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178394#issuecomment-1163079675
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178394-to-release-22.05 origin/release-22.05
cd .worktree/backport-178394-to-release-22.05
git checkout -b backport-178394-to-release-22.05
ancref=$(git merge-base 588c4f214ee5c98d3925666d84555025e5e6ea5c 6cfccb5648d9c94f4baaa68a3fa2a6d1f48d1a2d)
git cherry-pick -x $ancref..6cfccb5648d9c94f4baaa68a3fa2a6d1f48d1a2d
```
