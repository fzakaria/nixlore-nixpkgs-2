From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3006.2 -> 3006.3
Date: Sat, 23 Sep 2023 20:42:31 +0000
Message-ID: <254085.c1732405398@nixpkgs.nixlore.dev>
In-Reply-To: <254085@nixpkgs.nixlore.dev>
References: <254085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254085#issuecomment-1732405398
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254085-to-release-23.05 origin/release-23.05
cd .worktree/backport-254085-to-release-23.05
git checkout -b backport-254085-to-release-23.05
ancref=$(git merge-base ca58768bb056678a35e2c499762b181b3ce98b6b f91277e5b2da7a8709130edf35eb48ba6326ff15)
git cherry-pick -x $ancref..f91277e5b2da7a8709130edf35eb48ba6326ff15
```
