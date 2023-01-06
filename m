From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Fri, 06 Jan 2023 14:05:36 +0000
Message-ID: <155669.c1373689052@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1373689052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-155669-to-release-22.11 origin/release-22.11
cd .worktree/backport-155669-to-release-22.11
git checkout -b backport-155669-to-release-22.11
ancref=$(git merge-base cc116a47ef2bc58eb23bf221fc1a9abb6cf5ef48 c008b3d100a75da35696c5a09afc91f65a034c5e)
git cherry-pick -x $ancref..c008b3d100a75da35696c5a09afc91f65a034c5e
```
