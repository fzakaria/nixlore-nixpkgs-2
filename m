From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: 2.7.13 -> 2.7.14
Date: Mon, 07 Aug 2023 14:41:44 +0000
Message-ID: <240382.c1668000298@nixpkgs.nixlore.dev>
In-Reply-To: <240382@nixpkgs.nixlore.dev>
References: <240382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240382#issuecomment-1668000298
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240382-to-release-23.05 origin/release-23.05
cd .worktree/backport-240382-to-release-23.05
git checkout -b backport-240382-to-release-23.05
ancref=$(git merge-base 77486e63694b95ef083627fff080819c792d39b2 dfc33d3e6b23d68e4332c0c724235044e3741c00)
git cherry-pick -x $ancref..dfc33d3e6b23d68e4332c0c724235044e3741c00
```
