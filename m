From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Linux Kernel update 5.19.6 date 2022-08-31
Date: Thu, 01 Sep 2022 14:20:05 +0000
Message-ID: <189132.c1234350327@nixpkgs.nixlore.dev>
In-Reply-To: <189132@nixpkgs.nixlore.dev>
References: <189132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189132#issuecomment-1234350327
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189132-to-release-22.05 origin/release-22.05
cd .worktree/backport-189132-to-release-22.05
git checkout -b backport-189132-to-release-22.05
ancref=$(git merge-base 73305cc3d4e75f889eae95372168147b1b545061 a37389d4fe14dd7e5bd1d3a742f4df191e5debbe)
git cherry-pick -x $ancref..a37389d4fe14dd7e5bd1d3a742f4df191e5debbe
```
