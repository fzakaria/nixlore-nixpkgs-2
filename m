From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 6.2.3 -> 6.2.5
Date: Tue, 22 Jun 2021 00:22:55 +0000
Message-ID: <127709.c865431845@nixpkgs.nixlore.dev>
In-Reply-To: <127709@nixpkgs.nixlore.dev>
References: <127709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127709#issuecomment-865431845
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127709-to-release-21.05 origin/release-21.05
cd .worktree/backport-127709-to-release-21.05
git checkout -b backport-127709-to-release-21.05
ancref=$(git merge-base 59bbfdf32463a4c46b6ab0cc3913290b177a2269 d2db3b84dff582e57b6704888ff7637cb7117bcd)
git cherry-pick -x $ancref..d2db3b84dff582e57b6704888ff7637cb7117bcd
```
