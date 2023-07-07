From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Fri, 07 Jul 2023 08:30:53 +0000
Message-ID: <241690.c1625034966@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#issuecomment-1625034966
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241690-to-release-23.05 origin/release-23.05
cd .worktree/backport-241690-to-release-23.05
git checkout -b backport-241690-to-release-23.05
ancref=$(git merge-base 0ad0cc50395a085200bd7901258118e75a1c63ba 12cb2b0b4034f0df7cd575a0a547b9f3f56dae63)
git cherry-pick -x $ancref..12cb2b0b4034f0df7cd575a0a547b9f3f56dae63
```
