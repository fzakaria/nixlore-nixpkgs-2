From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xivlauncher: 1.0.1.0 -> 1.0.2
Date: Tue, 01 Nov 2022 21:49:13 +0000
Message-ID: <197431.c1299258489@nixpkgs.nixlore.dev>
In-Reply-To: <197431@nixpkgs.nixlore.dev>
References: <197431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197431#issuecomment-1299258489
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-197431-to-release-22.05 origin/release-22.05
cd .worktree/backport-197431-to-release-22.05
git checkout -b backport-197431-to-release-22.05
ancref=$(git merge-base b39fd6e4edef83cb4a135ebef98751ce23becc33 0b9ef60d38ba4f2731be07c2b6fe700285cc189c)
git cherry-pick -x $ancref..0b9ef60d38ba4f2731be07c2b6fe700285cc189c
```
