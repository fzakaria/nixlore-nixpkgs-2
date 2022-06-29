From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Linux kernel updates 2022-06-28
Date: Wed, 29 Jun 2022 08:51:35 +0000
Message-ID: <179477.c1169708716@nixpkgs.nixlore.dev>
In-Reply-To: <179477@nixpkgs.nixlore.dev>
References: <179477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179477#issuecomment-1169708716
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-179477-to-release-21.11 origin/release-21.11
cd .worktree/backport-179477-to-release-21.11
git checkout -b backport-179477-to-release-21.11
ancref=$(git merge-base c1b95184c1b5a78e1c2d5de724cfb135664df840 7d58f625e2bf0306255174aa0319f280b32f88b0)
git cherry-pick -x $ancref..7d58f625e2bf0306255174aa0319f280b32f88b0
```
