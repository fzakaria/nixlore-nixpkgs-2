From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: add wrapGAppsHook
Date: Sat, 03 Jul 2021 12:46:37 +0000
Message-ID: <129102.c873402349@nixpkgs.nixlore.dev>
In-Reply-To: <129102@nixpkgs.nixlore.dev>
References: <129102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129102#issuecomment-873402349
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129102-to-release-21.05 origin/release-21.05
cd .worktree/backport-129102-to-release-21.05
git checkout -b backport-129102-to-release-21.05
ancref=$(git merge-base 86bb7b63e262153373e692a5cdad834652e4ea5d 397e068a54c36e9aad2ac8a7e0a53ea0db4c3627)
git cherry-pick -x $ancref..397e068a54c36e9aad2ac8a7e0a53ea0db4c3627
```
