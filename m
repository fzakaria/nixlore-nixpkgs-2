From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: 0.11.0 -> 0.11.1
Date: Sun, 23 Jan 2022 16:02:20 +0000
Message-ID: <156099.c1019514495@nixpkgs.nixlore.dev>
In-Reply-To: <156099@nixpkgs.nixlore.dev>
References: <156099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156099#issuecomment-1019514495
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156099-to-release-21.11 origin/release-21.11
cd .worktree/backport-156099-to-release-21.11
git checkout -b backport-156099-to-release-21.11
ancref=$(git merge-base 7f7d950309a1431c23e7271c9115a1f75317735f 8b44c9171a00f8e1185dba598d276c6515cf20fa)
git cherry-pick -x $ancref..8b44c9171a00f8e1185dba598d276c6515cf20fa
```
