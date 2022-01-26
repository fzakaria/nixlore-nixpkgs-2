From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlc: fix build
Date: Wed, 26 Jan 2022 22:36:25 +0000
Message-ID: <156883.c1022666926@nixpkgs.nixlore.dev>
In-Reply-To: <156883@nixpkgs.nixlore.dev>
References: <156883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156883#issuecomment-1022666926
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156883-to-release-21.11 origin/release-21.11
cd .worktree/backport-156883-to-release-21.11
git checkout -b backport-156883-to-release-21.11
ancref=$(git merge-base f9a214044be750fb8e186b21e4dbe90ad2e2c0b2 59539a3d3e7a5e263747bdf03ca8e41318fcd5f5)
git cherry-pick -x $ancref..59539a3d3e7a5e263747bdf03ca8e41318fcd5f5
```
