From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2022.11.3 -> 2022.11.4
Date: Thu, 01 Dec 2022 11:56:18 +0000
Message-ID: <203910.c1333653665@nixpkgs.nixlore.dev>
In-Reply-To: <203910@nixpkgs.nixlore.dev>
References: <203910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203910#issuecomment-1333653665
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203910-to-release-22.11 origin/release-22.11
cd .worktree/backport-203910-to-release-22.11
git checkout -b backport-203910-to-release-22.11
ancref=$(git merge-base b2aeb9072b698553c2332e6bd6128eb0dce5e9ee 4e42a0ba0f59b4e00b6be3c12395f3453bf87a2c)
git cherry-pick -x $ancref..4e42a0ba0f59b4e00b6be3c12395f3453bf87a2c
```
