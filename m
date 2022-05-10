From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.9.1 -> 0.9.2
Date: Tue, 10 May 2022 10:45:34 +0000
Message-ID: <172224.c1122225675@nixpkgs.nixlore.dev>
In-Reply-To: <172224@nixpkgs.nixlore.dev>
References: <172224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172224#issuecomment-1122225675
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172224-to-release-21.11 origin/release-21.11
cd .worktree/backport-172224-to-release-21.11
git checkout -b backport-172224-to-release-21.11
ancref=$(git merge-base e2a1802777ecddcd3fce0d3d066cf8fc8c481dc9 145de7cdc8d8be8ebf9ee31dc8a25300cc7edc23)
git cherry-pick -x $ancref..145de7cdc8d8be8ebf9ee31dc8a25300cc7edc23
```
