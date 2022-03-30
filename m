From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element{-desktop,}: 1.10.7 -> 1.10.8
Date: Wed, 30 Mar 2022 00:25:57 +0000
Message-ID: <166274.c1082493625@nixpkgs.nixlore.dev>
In-Reply-To: <166274@nixpkgs.nixlore.dev>
References: <166274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166274#issuecomment-1082493625
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166274-to-release-21.11 origin/release-21.11
cd .worktree/backport-166274-to-release-21.11
git checkout -b backport-166274-to-release-21.11
ancref=$(git merge-base 99a10940864bcb5b492e79ce22c3f2cd2def6e68 1c223b63439ce7ddb5ac36138c03ba306794a9e1)
git cherry-pick -x $ancref..1c223b63439ce7ddb5ac36138c03ba306794a9e1
```
