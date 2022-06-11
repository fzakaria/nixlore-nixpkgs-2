From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.45.0 -> 5.45.1
Date: Sat, 11 Jun 2022 02:24:32 +0000
Message-ID: <177230.c1152837443@nixpkgs.nixlore.dev>
In-Reply-To: <177230@nixpkgs.nixlore.dev>
References: <177230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177230#issuecomment-1152837443
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-177230-to-release-21.11 origin/release-21.11
cd .worktree/backport-177230-to-release-21.11
git checkout -b backport-177230-to-release-21.11
ancref=$(git merge-base b03082ac7986809ae792dbf1c592ecd45c513ec8 2f7a870a4c6e364937cfbb2e1ae78a5d15bf1ae9)
git cherry-pick -x $ancref..2f7a870a4c6e364937cfbb2e1ae78a5d15bf1ae9
```
