From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_13: 2.13.3 -> 2.13.5
Date: Tue, 08 Aug 2023 14:35:42 +0000
Message-ID: <247803.c1669747043@nixpkgs.nixlore.dev>
In-Reply-To: <247803@nixpkgs.nixlore.dev>
References: <247803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247803#issuecomment-1669747043
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247803-to-release-23.05 origin/release-23.05
cd .worktree/backport-247803-to-release-23.05
git checkout -b backport-247803-to-release-23.05
ancref=$(git merge-base 20831fcd9499fa096830b247f25914a98187d751 94f1579e7a92ff7f1fdfcb887d94597cbe97f509)
git cherry-pick -x $ancref..94f1579e7a92ff7f1fdfcb887d94597cbe97f509
```
