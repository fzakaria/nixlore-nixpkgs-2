From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: 0.11.6 -> 0.11.7
Date: Thu, 21 Jul 2022 04:16:07 +0000
Message-ID: <182087.c1191018632@nixpkgs.nixlore.dev>
In-Reply-To: <182087@nixpkgs.nixlore.dev>
References: <182087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182087#issuecomment-1191018632
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182087-to-release-22.05 origin/release-22.05
cd .worktree/backport-182087-to-release-22.05
git checkout -b backport-182087-to-release-22.05
ancref=$(git merge-base ac34850de2bcf6d092e18071eb2aef6262775dc4 f49a09b5a2effde9bc1cdbab8133935a9ab3b9ea)
git cherry-pick -x $ancref..f49a09b5a2effde9bc1cdbab8133935a9ab3b9ea
```
