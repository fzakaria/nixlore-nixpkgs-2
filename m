From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: mark versions <= 12 as EOL
Date: Sat, 15 Jan 2022 22:57:13 +0000
Message-ID: <155072.c1013767419@nixpkgs.nixlore.dev>
In-Reply-To: <155072@nixpkgs.nixlore.dev>
References: <155072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155072#issuecomment-1013767419
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155072-to-release-21.11 origin/release-21.11
cd .worktree/backport-155072-to-release-21.11
git checkout -b backport-155072-to-release-21.11
ancref=$(git merge-base 6aff25df1129511f7b39f1439a8413fc6dc3edab 79e607c35195d45ea766450831b6f954099c30d5)
git cherry-pick -x $ancref..79e607c35195d45ea766450831b6f954099c30d5
```
