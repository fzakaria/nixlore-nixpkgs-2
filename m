From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix resource search paths
Date: Sun, 05 Jun 2022 08:56:09 +0000
Message-ID: <174287.c1146767749@nixpkgs.nixlore.dev>
In-Reply-To: <174287@nixpkgs.nixlore.dev>
References: <174287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174287#issuecomment-1146767749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-174287-to-release-22.05 origin/release-22.05
cd .worktree/backport-174287-to-release-22.05
git checkout -b backport-174287-to-release-22.05
ancref=$(git merge-base b3108f312c4e43573faa510ba49e46ff1a829153 eb67fa3b586bed4ef020452bc17d8e6d8d516d13)
git cherry-pick -x $ancref..eb67fa3b586bed4ef020452bc17d8e6d8d516d13
```
