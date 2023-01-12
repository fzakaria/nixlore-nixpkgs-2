From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gitpython: 3.1.29 -> 3.1.30
Date: Thu, 12 Jan 2023 17:14:59 +0000
Message-ID: <210074.c1380744563@nixpkgs.nixlore.dev>
In-Reply-To: <210074@nixpkgs.nixlore.dev>
References: <210074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210074#issuecomment-1380744563
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210074-to-release-22.11 origin/release-22.11
cd .worktree/backport-210074-to-release-22.11
git checkout -b backport-210074-to-release-22.11
ancref=$(git merge-base 45affef7153cfd0962fe24218c6215e144ac087c d792f00a19e7f4dfae73803b602dc2d35e8bb102)
git cherry-pick -x $ancref..d792f00a19e7f4dfae73803b602dc2d35e8bb102
```
