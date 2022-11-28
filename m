From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt, perlPackages.SysVirt: 8.8.0 -> 8.9.0
Date: Mon, 28 Nov 2022 10:48:32 +0000
Message-ID: <203413.c1328872877@nixpkgs.nixlore.dev>
In-Reply-To: <203413@nixpkgs.nixlore.dev>
References: <203413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203413#issuecomment-1328872877
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-203413-to-release-22.05 origin/release-22.05
cd .worktree/backport-203413-to-release-22.05
git checkout -b backport-203413-to-release-22.05
ancref=$(git merge-base f2f39a2aff7a458d05f205a63d805029ae8f5be5 065af611420dc1ebb34cafc2265b649fb379896f)
git cherry-pick -x $ancref..065af611420dc1ebb34cafc2265b649fb379896f
```
