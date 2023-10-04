From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.35.0 -> 2.36.0
Date: Wed, 04 Oct 2023 21:41:36 +0000
Message-ID: <258847.c1747682383@nixpkgs.nixlore.dev>
In-Reply-To: <258847@nixpkgs.nixlore.dev>
References: <258847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258847#issuecomment-1747682383
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258847-to-release-23.05 origin/release-23.05
cd .worktree/backport-258847-to-release-23.05
git checkout -b backport-258847-to-release-23.05
ancref=$(git merge-base e61356b9863f71e7b965f9b8ac3820e7d71af1a0 0601ecad49981a4be7085fe3f37c3189d7777148)
git cherry-pick -x $ancref..0601ecad49981a4be7085fe3f37c3189d7777148
```
