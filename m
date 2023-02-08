From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 22.1.7 -> 22.1.8
Date: Wed, 08 Feb 2023 08:54:57 +0000
Message-ID: <215177.c1422246991@nixpkgs.nixlore.dev>
In-Reply-To: <215177@nixpkgs.nixlore.dev>
References: <215177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215177#issuecomment-1422246991
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215177-to-release-22.11 origin/release-22.11
cd .worktree/backport-215177-to-release-22.11
git checkout -b backport-215177-to-release-22.11
ancref=$(git merge-base 29a22901dfb3da433928e98422da78fca73e95d0 900cf6ed74dd30449ccd340af67fea0b66d793f2)
git cherry-pick -x $ancref..900cf6ed74dd30449ccd340af67fea0b66d793f2
```
