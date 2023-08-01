From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: 2.1.1 -> 2.1.2
Date: Tue, 01 Aug 2023 01:17:21 +0000
Message-ID: <246323.c1659420850@nixpkgs.nixlore.dev>
In-Reply-To: <246323@nixpkgs.nixlore.dev>
References: <246323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246323#issuecomment-1659420850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246323-to-release-23.05 origin/release-23.05
cd .worktree/backport-246323-to-release-23.05
git checkout -b backport-246323-to-release-23.05
ancref=$(git merge-base bf287a02caa56ce0c71e01723315894af2f062d0 237fb1483246285ce1ed60e6ab40d760a8f7af06)
git cherry-pick -x $ancref..237fb1483246285ce1ed60e6ab40d760a8f7af06
```
