From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui-beta: 8.10.8-13 -> 8.10.8-42
Date: Wed, 06 Sep 2023 18:03:24 +0000
Message-ID: <240144.c1708853930@nixpkgs.nixlore.dev>
In-Reply-To: <240144@nixpkgs.nixlore.dev>
References: <240144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240144#issuecomment-1708853930
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240144-to-release-23.05 origin/release-23.05
cd .worktree/backport-240144-to-release-23.05
git checkout -b backport-240144-to-release-23.05
ancref=$(git merge-base 1fab0a6526d0be9e091f18b9d4ace330a726a45e 75a1eb09fe1221b3c4f9be4c40a97cd15bd2e1d8)
git cherry-pick -x $ancref..75a1eb09fe1221b3c4f9be4c40a97cd15bd2e1d8
```
