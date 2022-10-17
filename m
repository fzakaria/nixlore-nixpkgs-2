From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 22.1.3.907-1 -> 22.9.1.1110-1
Date: Mon, 17 Oct 2022 22:10:53 +0000
Message-ID: <196288.c1281559423@nixpkgs.nixlore.dev>
In-Reply-To: <196288@nixpkgs.nixlore.dev>
References: <196288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196288#issuecomment-1281559423
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196288-to-release-22.05 origin/release-22.05
cd .worktree/backport-196288-to-release-22.05
git checkout -b backport-196288-to-release-22.05
ancref=$(git merge-base e899e67e919f052dde86e4174d24469b86427986 81986fc7dfc511052f39764c5b3e9c8a44132310)
git cherry-pick -x $ancref..81986fc7dfc511052f39764c5b3e9c8a44132310
```
