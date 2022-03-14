From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.linux_4_4: drop
Date: Mon, 14 Mar 2022 06:51:31 +0000
Message-ID: <159237.c1066437650@nixpkgs.nixlore.dev>
In-Reply-To: <159237@nixpkgs.nixlore.dev>
References: <159237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159237#issuecomment-1066437650
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159237-to-release-21.11 origin/release-21.11
cd .worktree/backport-159237-to-release-21.11
git checkout -b backport-159237-to-release-21.11
ancref=$(git merge-base 6f9cb9aa5630747e7ecbb847c4af167e3c0b32bc 5177d2aeef02ac458e005bbe73f3a45be82a6f65)
git cherry-pick -x $ancref..5177d2aeef02ac458e005bbe73f3a45be82a6f65
```
