From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Sat, 21 Oct 2023 11:04:01 +0000
Message-ID: <260423.c1773756604@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1773756604
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260423-to-release-23.05 origin/release-23.05
cd .worktree/backport-260423-to-release-23.05
git checkout -b backport-260423-to-release-23.05
ancref=$(git merge-base f9ac2c657d28c9db12184904ef4febbacae33a4c 806f4b63c021d62bb12200f2f2f907072b355cd2)
git cherry-pick -x $ancref..806f4b63c021d62bb12200f2f2f907072b355cd2
```
