From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-ssh-plus: 0.7.1 -> 0.7.2
Date: Sun, 17 Sep 2023 07:43:44 +0000
Message-ID: <255366.c1722416287@nixpkgs.nixlore.dev>
In-Reply-To: <255366@nixpkgs.nixlore.dev>
References: <255366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255366#issuecomment-1722416287
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255366-to-release-23.05 origin/release-23.05
cd .worktree/backport-255366-to-release-23.05
git checkout -b backport-255366-to-release-23.05
ancref=$(git merge-base 7fb1b6096567f4a5e7e5f195396950a77d8d85d7 2f573c4839320f09a1a401b8a6315c951ae1b516)
git cherry-pick -x $ancref..2f573c4839320f09a1a401b8a6315c951ae1b516
```
