From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.11 -> 1.19.12
Date: Thu, 03 Aug 2023 02:24:08 +0000
Message-ID: <246662.c1663202436@nixpkgs.nixlore.dev>
In-Reply-To: <246662@nixpkgs.nixlore.dev>
References: <246662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246662#issuecomment-1663202436
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246662-to-release-23.05 origin/release-23.05
cd .worktree/backport-246662-to-release-23.05
git checkout -b backport-246662-to-release-23.05
ancref=$(git merge-base 5aeb601daec87e5cefb01b68266282d5072aed34 8e2ea0bc06468926a064a1f7b6b75659db4815f2)
git cherry-pick -x $ancref..8e2ea0bc06468926a064a1f7b6b75659db4815f2
```
