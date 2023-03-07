From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6.0: 6.0.403 -> 6.0.405
Date: Tue, 07 Mar 2023 21:04:31 +0000
Message-ID: <206767.c1458872560@nixpkgs.nixlore.dev>
In-Reply-To: <206767@nixpkgs.nixlore.dev>
References: <206767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206767#issuecomment-1458872560
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206767-to-release-22.11 origin/release-22.11
cd .worktree/backport-206767-to-release-22.11
git checkout -b backport-206767-to-release-22.11
ancref=$(git merge-base 9852294f15c380cd61fd441538982426f8ee8ccc 6cb0f3d70ba06cff5e7f47fd5134b17c89c90291)
git cherry-pick -x $ancref..6cb0f3d70ba06cff5e7f47fd5134b17c89c90291
```
