From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.31.0 -> 6.32.0, 6.32.0-beta.1 -> 6.33.0-beta.1
Date: Sat, 30 Sep 2023 14:09:51 +0000
Message-ID: <258129.c1741774808@nixpkgs.nixlore.dev>
In-Reply-To: <258129@nixpkgs.nixlore.dev>
References: <258129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258129#issuecomment-1741774808
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258129-to-release-23.05 origin/release-23.05
cd .worktree/backport-258129-to-release-23.05
git checkout -b backport-258129-to-release-23.05
ancref=$(git merge-base ed66c817ab4ec6f086d2ea7cb5770f380a84a5a3 2a2baae6c6de86ad7a4fadb0818bb57d726ee8ac)
git cherry-pick -x $ancref..2a2baae6c6de86ad7a4fadb0818bb57d726ee8ac
```
