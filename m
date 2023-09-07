From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitui: 0.24.1 -> 0.24.2
Date: Thu, 07 Sep 2023 08:28:12 +0000
Message-ID: <253365.c1709701512@nixpkgs.nixlore.dev>
In-Reply-To: <253365@nixpkgs.nixlore.dev>
References: <253365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253365#issuecomment-1709701512
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253365-to-release-23.05 origin/release-23.05
cd .worktree/backport-253365-to-release-23.05
git checkout -b backport-253365-to-release-23.05
ancref=$(git merge-base 481ae84e99b13c0b4ac120adb91bd33b5537c635 40daff23f8c89ade104796fa05a8c1732c8bb4ab)
git cherry-pick -x $ancref..40daff23f8c89ade104796fa05a8c1732c8bb4ab
```
