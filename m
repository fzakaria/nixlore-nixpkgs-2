From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: reinit at 6.1.0-beta.1
Date: Sun, 12 Mar 2023 21:06:40 +0000
Message-ID: <199592.c1465299912@nixpkgs.nixlore.dev>
In-Reply-To: <199592@nixpkgs.nixlore.dev>
References: <199592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199592#issuecomment-1465299912
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-199592-to-release-22.11 origin/release-22.11
cd .worktree/backport-199592-to-release-22.11
git checkout -b backport-199592-to-release-22.11
ancref=$(git merge-base ffca9ffaaafb38c8979068cee98b2644bd3f14cb bd35bc1f873a09f0b8c7fbf1a3860a9debe45a05)
git cherry-pick -x $ancref..bd35bc1f873a09f0b8c7fbf1a3860a9debe45a05
```
