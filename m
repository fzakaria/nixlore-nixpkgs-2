From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: 106.0.4 -> 106.0.5
Date: Fri, 04 Nov 2022 23:04:07 +0000
Message-ID: <199584.c1304325222@nixpkgs.nixlore.dev>
In-Reply-To: <199584@nixpkgs.nixlore.dev>
References: <199584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199584#issuecomment-1304325222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199584-to-release-22.05 origin/release-22.05
cd .worktree/backport-199584-to-release-22.05
git checkout -b backport-199584-to-release-22.05
ancref=$(git merge-base f48c02d583e5c2bb23d38913eb643449af4f5781 c01fdc7455143e4fea2d36bee4c8db7ab8df1192)
git cherry-pick -x $ancref..c01fdc7455143e4fea2d36bee4c8db7ab8df1192
```
