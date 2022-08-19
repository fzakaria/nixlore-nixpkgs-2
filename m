From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.30.2 -> 1.30.3
Date: Fri, 19 Aug 2022 13:31:19 +0000
Message-ID: <187104.c1220687052@nixpkgs.nixlore.dev>
In-Reply-To: <187104@nixpkgs.nixlore.dev>
References: <187104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187104#issuecomment-1220687052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187104-to-release-22.05 origin/release-22.05
cd .worktree/backport-187104-to-release-22.05
git checkout -b backport-187104-to-release-22.05
ancref=$(git merge-base a1bc7b4dbe4f0f979d810e71b40e1ab6c1768d33 2c30675e9d972aea3f3d5fdc079388b36708865c)
git cherry-pick -x $ancref..2c30675e9d972aea3f3d5fdc079388b36708865c
```
