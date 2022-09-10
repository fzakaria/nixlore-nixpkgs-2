From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: 3.5.4 -> 3.6.0
Date: Sat, 10 Sep 2022 18:48:13 +0000
Message-ID: <190155.c1242786782@nixpkgs.nixlore.dev>
In-Reply-To: <190155@nixpkgs.nixlore.dev>
References: <190155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190155#issuecomment-1242786782
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-190155-to-release-22.05 origin/release-22.05
cd .worktree/backport-190155-to-release-22.05
git checkout -b backport-190155-to-release-22.05
ancref=$(git merge-base 0446732359536566de33d8893bd4c682174e31e2 02a0ee9a3b20be0b49c92dcdf2be1f0b73808094)
git cherry-pick -x $ancref..02a0ee9a3b20be0b49c92dcdf2be1f0b73808094
```
