From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 15.3, 14.8, 13.11, 12.15 and 11.20
Date: Fri, 12 May 2023 12:49:12 +0000
Message-ID: <231306.c1545694261@nixpkgs.nixlore.dev>
In-Reply-To: <231306@nixpkgs.nixlore.dev>
References: <231306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231306#issuecomment-1545694261
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-231306-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-231306-to-staging-22.11
git checkout -b backport-231306-to-staging-22.11
ancref=$(git merge-base d1c4b927cb7e277971d83ede295fd65486b4c5f0 3abafec08f228c6c592c8d7f8b449dff00bdb702)
git cherry-pick -x $ancref..3abafec08f228c6c592c8d7f8b449dff00bdb702
```
