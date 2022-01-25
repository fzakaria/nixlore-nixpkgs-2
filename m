From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.6.3 -> 14.7.0
Date: Tue, 25 Jan 2022 18:11:19 +0000
Message-ID: <156299.c1021470286@nixpkgs.nixlore.dev>
In-Reply-To: <156299@nixpkgs.nixlore.dev>
References: <156299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156299#issuecomment-1021470286
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156299-to-release-21.11 origin/release-21.11
cd .worktree/backport-156299-to-release-21.11
git checkout -b backport-156299-to-release-21.11
ancref=$(git merge-base 1b1fe46bb1f2d86cd47353c8d921f6c09677b294 b4826ddfb46d0226143580f3139bd3754b61fd96)
git cherry-pick -x $ancref..b4826ddfb46d0226143580f3139bd3754b61fd96
```
