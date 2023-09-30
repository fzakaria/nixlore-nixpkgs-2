From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.58.129 -> 1.58.135
Date: Sat, 30 Sep 2023 14:02:37 +0000
Message-ID: <258060.c1741773324@nixpkgs.nixlore.dev>
In-Reply-To: <258060@nixpkgs.nixlore.dev>
References: <258060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258060#issuecomment-1741773324
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258060-to-release-23.05 origin/release-23.05
cd .worktree/backport-258060-to-release-23.05
git checkout -b backport-258060-to-release-23.05
ancref=$(git merge-base ff75cea66debc664ef1b4791e2eaa046068323c3 1d5b5b5062db1fd026ffaac22beeb688cbfa33a8)
git cherry-pick -x $ancref..1d5b5b5062db1fd026ffaac22beeb688cbfa33a8
```
