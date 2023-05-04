From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toot: 0.34.1 -> 0.36.0
Date: Thu, 04 May 2023 22:00:39 +0000
Message-ID: <227688.c1535464306@nixpkgs.nixlore.dev>
In-Reply-To: <227688@nixpkgs.nixlore.dev>
References: <227688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227688#issuecomment-1535464306
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227688-to-release-22.11 origin/release-22.11
cd .worktree/backport-227688-to-release-22.11
git checkout -b backport-227688-to-release-22.11
ancref=$(git merge-base d2cf4b6580893a25a7208fd3fd2558577ca00e6c 84cb6616807b2ad006b2b2f5d5620fd9dd181b29)
git cherry-pick -x $ancref..84cb6616807b2ad006b2b2f5d5620fd9dd181b29
```
