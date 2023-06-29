From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mariadb: 10.11.4, 10.10.5, 10.6.14, 10.5.21 & 10.4.30
Date: Thu, 29 Jun 2023 13:38:01 +0000
Message-ID: <236845.c1613199634@nixpkgs.nixlore.dev>
In-Reply-To: <236845@nixpkgs.nixlore.dev>
References: <236845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236845#issuecomment-1613199634
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236845-to-release-23.05 origin/release-23.05
cd .worktree/backport-236845-to-release-23.05
git checkout -b backport-236845-to-release-23.05
ancref=$(git merge-base ccde02dcbc29eab5fe745c5f4c08c905584627bc ed5a9f057427eda4c393f209431017bddc62a654)
git cherry-pick -x $ancref..ed5a9f057427eda4c393f209431017bddc62a654
```
