From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.3.3.52 -> 23.3.5.9
Date: Mon, 26 Jun 2023 04:40:03 +0000
Message-ID: <239791.c1606581249@nixpkgs.nixlore.dev>
In-Reply-To: <239791@nixpkgs.nixlore.dev>
References: <239791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239791#issuecomment-1606581249
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239791-to-release-23.05 origin/release-23.05
cd .worktree/backport-239791-to-release-23.05
git checkout -b backport-239791-to-release-23.05
ancref=$(git merge-base 1074664caf27be0a4a22bd391f5284a9b355f5b3 93163e4bd45596c0921d7160002b7f110a7726f2)
git cherry-pick -x $ancref..93163e4bd45596c0921d7160002b7f110a7726f2
```
