From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.snowflake-connector-python: 2.8.0 -> 2.8.2
Date: Tue, 29 Nov 2022 19:14:20 +0000
Message-ID: <203398.c1331172181@nixpkgs.nixlore.dev>
In-Reply-To: <203398@nixpkgs.nixlore.dev>
References: <203398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203398#issuecomment-1331172181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-203398-to-release-22.05 origin/release-22.05
cd .worktree/backport-203398-to-release-22.05
git checkout -b backport-203398-to-release-22.05
ancref=$(git merge-base 2eb0a97773a6cce3e07db1bdc859e310c09efd3b c3a00241700de8c4c7bee20614a6f918346be66e)
git cherry-pick -x $ancref..c3a00241700de8c4c7bee20614a6f918346be66e
```
