From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lispPackages_new.sbclPackages.{png,cl-devil,zmq}: Fix build
Date: Thu, 01 Dec 2022 01:29:56 +0000
Message-ID: <202904.c1333018694@nixpkgs.nixlore.dev>
In-Reply-To: <202904@nixpkgs.nixlore.dev>
References: <202904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202904#issuecomment-1333018694
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-202904-to-release-22.11 origin/release-22.11
cd .worktree/backport-202904-to-release-22.11
git checkout -b backport-202904-to-release-22.11
ancref=$(git merge-base 352c671335311caee42d70b0416531e837179f25 a4baa55d41605886ed54f3391e76189d687cff95)
git cherry-pick -x $ancref..a4baa55d41605886ed54f3391e76189d687cff95
```
