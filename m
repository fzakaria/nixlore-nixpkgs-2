From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: add x-scheme-handler/zotero to desktop file
Date: Fri, 01 Apr 2022 08:13:46 +0000
Message-ID: <166771.c1085578365@nixpkgs.nixlore.dev>
In-Reply-To: <166771@nixpkgs.nixlore.dev>
References: <166771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166771#issuecomment-1085578365
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166771-to-release-21.11 origin/release-21.11
cd .worktree/backport-166771-to-release-21.11
git checkout -b backport-166771-to-release-21.11
ancref=$(git merge-base ee1c4365d1dbdb595a175e0d7c5cdc3e4910482e c2b82609818cd09043e218537489366fbfeae5d7)
git cherry-pick -x $ancref..c2b82609818cd09043e218537489366fbfeae5d7
```
