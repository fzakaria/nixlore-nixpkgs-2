From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leveldb: reenable RTTI in build
Date: Thu, 30 Dec 2021 15:19:12 +0000
Message-ID: <152283.c1003073016@nixpkgs.nixlore.dev>
In-Reply-To: <152283@nixpkgs.nixlore.dev>
References: <152283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152283#issuecomment-1003073016
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-152283-to-release-21.11 origin/release-21.11
cd .worktree/backport-152283-to-release-21.11
git checkout -b backport-152283-to-release-21.11
ancref=$(git merge-base bd241e39f366eb7a41ea94f04f7af5c9508da632 5d2fefe6e57bbd043a4f948a93611b05fda6dfd4)
git cherry-pick -x $ancref..5d2fefe6e57bbd043a4f948a93611b05fda6dfd4
```
