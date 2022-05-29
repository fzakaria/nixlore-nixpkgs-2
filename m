From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.2.15 -> 1.3.0
Date: Sun, 29 May 2022 17:37:56 +0000
Message-ID: <175302.c1140493444@nixpkgs.nixlore.dev>
In-Reply-To: <175302@nixpkgs.nixlore.dev>
References: <175302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175302#issuecomment-1140493444
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-175302-to-release-21.11 origin/release-21.11
cd .worktree/backport-175302-to-release-21.11
git checkout -b backport-175302-to-release-21.11
ancref=$(git merge-base 5908b6d222260e12d1456836a3646bedf7f3f7af 4330af7dd81e73cd9cbcf4578f979df4e336f87e)
git cherry-pick -x $ancref..4330af7dd81e73cd9cbcf4578f979df4e336f87e
```
