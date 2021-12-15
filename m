From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.32.115 -> 1.33.106
Date: Wed, 15 Dec 2021 07:55:35 +0000
Message-ID: <150797.c994465712@nixpkgs.nixlore.dev>
In-Reply-To: <150797@nixpkgs.nixlore.dev>
References: <150797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150797#issuecomment-994465712
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150797-to-release-21.11 origin/release-21.11
cd .worktree/backport-150797-to-release-21.11
git checkout -b backport-150797-to-release-21.11
ancref=$(git merge-base 65622b7945cee939ffe2d8efaad43e6aa3ff26bc c3c776954c83dd53d917de9c0fa65268c6146210)
git cherry-pick -x $ancref..c3c776954c83dd53d917de9c0fa65268c6146210
```
