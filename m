From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Mon, 01 Nov 2021 13:17:50 +0000
Message-ID: <143234.c956226478@nixpkgs.nixlore.dev>
In-Reply-To: <143234@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#issuecomment-956226478
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143234-to-release-21.05 origin/release-21.05
cd .worktree/backport-143234-to-release-21.05
git checkout -b backport-143234-to-release-21.05
ancref=$(git merge-base 73951697f00d01acb2c680e6916580d9eccaff85 63185299f4c8beecac7e204dc20394f38e68a477)
git cherry-pick -x $ancref..63185299f4c8beecac7e204dc20394f38e68a477
```
