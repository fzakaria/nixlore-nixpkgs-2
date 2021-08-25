From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2021.08.02 -> 2021.08.10
Date: Wed, 25 Aug 2021 10:36:51 +0000
Message-ID: <135536.c905383005@nixpkgs.nixlore.dev>
In-Reply-To: <135536@nixpkgs.nixlore.dev>
References: <135536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135536#issuecomment-905383005
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135536-to-release-21.05 origin/release-21.05
cd .worktree/backport-135536-to-release-21.05
git checkout -b backport-135536-to-release-21.05
ancref=$(git merge-base 88226ea038e538e09c272a7c56ba73c3f5eed57f 288b36f84cb7b81af0541e6e5706460978ad70a5)
git cherry-pick -x $ancref..288b36f84cb7b81af0541e6e5706460978ad70a5
```
