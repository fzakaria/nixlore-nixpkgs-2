From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: 1.8.2 -> 1.9.0, fixes CVE-2021-39175
Date: Thu, 23 Sep 2021 19:22:02 +0000
Message-ID: <138468.c926089386@nixpkgs.nixlore.dev>
In-Reply-To: <138468@nixpkgs.nixlore.dev>
References: <138468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138468#issuecomment-926089386
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138468-to-release-21.05 origin/release-21.05
cd .worktree/backport-138468-to-release-21.05
git checkout -b backport-138468-to-release-21.05
ancref=$(git merge-base 5aef5e8d1ed1d75eb3aed18133be26404d0ed433 e187f77cebfb7ef016e6ee1c34b132b4c082a94e)
git cherry-pick -x $ancref..e187f77cebfb7ef016e6ee1c34b132b4c082a94e
```
