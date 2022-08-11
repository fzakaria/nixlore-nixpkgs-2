From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: 0.2.0 -> 0.2.1
Date: Thu, 11 Aug 2022 13:24:50 +0000
Message-ID: <185991.c1211985908@nixpkgs.nixlore.dev>
In-Reply-To: <185991@nixpkgs.nixlore.dev>
References: <185991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185991#issuecomment-1211985908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185991-to-release-22.05 origin/release-22.05
cd .worktree/backport-185991-to-release-22.05
git checkout -b backport-185991-to-release-22.05
ancref=$(git merge-base 4853dbb55b4e7bcf457f48e0eae2cdf898b71118 1cf6528627c6cfced7ee38313dbbc11ce9dbdb7a)
git cherry-pick -x $ancref..1cf6528627c6cfced7ee38313dbbc11ce9dbdb7a
```
