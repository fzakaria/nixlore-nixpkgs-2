From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: patches for CVE-2022-31214
Date: Wed, 08 Jun 2022 22:26:07 +0000
Message-ID: <176907.c1150474791@nixpkgs.nixlore.dev>
In-Reply-To: <176907@nixpkgs.nixlore.dev>
References: <176907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176907#issuecomment-1150474791
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176907-to-release-21.11 origin/release-21.11
cd .worktree/backport-176907-to-release-21.11
git checkout -b backport-176907-to-release-21.11
ancref=$(git merge-base 0eabc2a88880199eaa8585bdcd65d65dec746511 b31db15de008f0a8f5f62c5e477c69165d8458a1)
git cherry-pick -x $ancref..b31db15de008f0a8f5f62c5e477c69165d8458a1
```
