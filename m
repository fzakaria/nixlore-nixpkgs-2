From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.8.9 -> 10.8.10
Date: Sun, 23 Apr 2023 16:53:16 +0000
Message-ID: <227830.c1519109298@nixpkgs.nixlore.dev>
In-Reply-To: <227830@nixpkgs.nixlore.dev>
References: <227830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227830#issuecomment-1519109298
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227830-to-release-22.11 origin/release-22.11
cd .worktree/backport-227830-to-release-22.11
git checkout -b backport-227830-to-release-22.11
ancref=$(git merge-base 87378fb42b6816e757d81aab3cd040aab8bf9a73 a5cbcee70b0a1e3711f41ffcb6b6ab64a22e080a)
git cherry-pick -x $ancref..a5cbcee70b0a1e3711f41ffcb6b6ab64a22e080a
```
