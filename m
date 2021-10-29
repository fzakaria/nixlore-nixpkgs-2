From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssldump: enable on darwin
Date: Fri, 29 Oct 2021 18:41:48 +0000
Message-ID: <143670.c954967778@nixpkgs.nixlore.dev>
In-Reply-To: <143670@nixpkgs.nixlore.dev>
References: <143670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143670#issuecomment-954967778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143670-to-release-21.05 origin/release-21.05
cd .worktree/backport-143670-to-release-21.05
git checkout -b backport-143670-to-release-21.05
ancref=$(git merge-base ad5aba1e1e46c9e78ef7d67cda50ae5eb32afff2 f84cf9b4add986190650676930bc02d20493f5d1)
git cherry-pick -x $ancref..f84cf9b4add986190650676930bc02d20493f5d1
```
