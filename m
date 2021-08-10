From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 18:22:39 +0000
Message-ID: <133306.c896214093@nixpkgs.nixlore.dev>
In-Reply-To: <133306@nixpkgs.nixlore.dev>
References: <133306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133306#issuecomment-896214093
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-133306-to-release-21.05 origin/release-21.05
cd .worktree/backport-133306-to-release-21.05
git checkout -b backport-133306-to-release-21.05
ancref=$(git merge-base 5a587da43ce8d83bf76a19d62050f4e44cce0973 2f59b54e3f1318c4e0a6079baebf621b9b402880)
git cherry-pick -x $ancref..2f59b54e3f1318c4e0a6079baebf621b9b402880
```
