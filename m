From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix darwin build
Date: Thu, 02 Dec 2021 14:46:23 +0000
Message-ID: <148251.c984694165@nixpkgs.nixlore.dev>
In-Reply-To: <148251@nixpkgs.nixlore.dev>
References: <148251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148251#issuecomment-984694165
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-148251-to-release-21.05 origin/release-21.05
cd .worktree/backport-148251-to-release-21.05
git checkout -b backport-148251-to-release-21.05
ancref=$(git merge-base 8ad2c0423eb1d35701ed8092f03cdb32e0959795 56ea0c9308e084acdf59b46721619cc847ae8b06)
git cherry-pick -x $ancref..56ea0c9308e084acdf59b46721619cc847ae8b06
```
