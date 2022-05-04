From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.57.0 -> 1.58.0
Date: Wed, 04 May 2022 07:36:38 +0000
Message-ID: <171390.c1117012108@nixpkgs.nixlore.dev>
In-Reply-To: <171390@nixpkgs.nixlore.dev>
References: <171390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171390#issuecomment-1117012108
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171390-to-release-21.11 origin/release-21.11
cd .worktree/backport-171390-to-release-21.11
git checkout -b backport-171390-to-release-21.11
ancref=$(git merge-base 67f614650047eae778594fa83535b274c8ca8e09 7f1ddd2da55978274f012cd05a3b803050cabb40)
git cherry-pick -x $ancref..7f1ddd2da55978274f012cd05a3b803050cabb40
```
