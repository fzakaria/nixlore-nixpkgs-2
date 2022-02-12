From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: 3.1.6 -> 3.1.7
Date: Sat, 12 Feb 2022 11:16:35 +0000
Message-ID: <159485.c1037150783@nixpkgs.nixlore.dev>
In-Reply-To: <159485@nixpkgs.nixlore.dev>
References: <159485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159485#issuecomment-1037150783
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159485-to-release-21.11 origin/release-21.11
cd .worktree/backport-159485-to-release-21.11
git checkout -b backport-159485-to-release-21.11
ancref=$(git merge-base 4dcf7b473d75707e8066bba6b0a14606ffe4a6cd 96bdf78c82a92af7ba9a78f689ac306c1b99c01c)
git cherry-pick -x $ancref..96bdf78c82a92af7ba9a78f689ac306c1b99c01c
```
