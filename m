From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: 0.12.0 -> 0.13.0
Date: Tue, 13 Jun 2023 17:47:32 +0000
Message-ID: <235817.c1589767924@nixpkgs.nixlore.dev>
In-Reply-To: <235817@nixpkgs.nixlore.dev>
References: <235817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235817#issuecomment-1589767924
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-235817-to-release-23.05 origin/release-23.05
cd .worktree/backport-235817-to-release-23.05
git checkout -b backport-235817-to-release-23.05
ancref=$(git merge-base 8d0598da60f5e81748da095cc5eefc31d6e59ec3 9c04f9ec7d03dcfcbe22eb927991a34123c40067)
git cherry-pick -x $ancref..9c04f9ec7d03dcfcbe22eb927991a34123c40067
```
