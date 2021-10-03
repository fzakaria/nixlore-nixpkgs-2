From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Electron
Date: Sun, 03 Oct 2021 02:44:27 +0000
Message-ID: <139982.c932852117@nixpkgs.nixlore.dev>
In-Reply-To: <139982@nixpkgs.nixlore.dev>
References: <139982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139982#issuecomment-932852117
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139982-to-release-21.05 origin/release-21.05
cd .worktree/backport-139982-to-release-21.05
git checkout -b backport-139982-to-release-21.05
ancref=$(git merge-base 21b1cfe68404faf6082e8266d7ee1e10171a4fea 8ce19c9399370cb9c173af1b15bf970004946258)
git cherry-pick -x $ancref..8ce19c9399370cb9c173af1b15bf970004946258
```
