From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux_lqx: 5.14.18 -> 5.15.16
Date: Wed, 26 Jan 2022 13:49:54 +0000
Message-ID: <151432.c1022214854@nixpkgs.nixlore.dev>
In-Reply-To: <151432@nixpkgs.nixlore.dev>
References: <151432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151432#issuecomment-1022214854
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-151432-to-release-21.11 origin/release-21.11
cd .worktree/backport-151432-to-release-21.11
git checkout -b backport-151432-to-release-21.11
ancref=$(git merge-base 7dcb25726b3a5ed3896fe38362f631ca5bed4a6e 155ea72476083cf0c9b4b319a5ecb77db73dd566)
git cherry-pick -x $ancref..155ea72476083cf0c9b4b319a5ecb77db73dd566
```
