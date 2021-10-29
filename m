From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 95.0.4638.54 -> 95.0.4638.69
Date: Fri, 29 Oct 2021 21:26:20 +0000
Message-ID: <143741.c955057492@nixpkgs.nixlore.dev>
In-Reply-To: <143741@nixpkgs.nixlore.dev>
References: <143741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143741#issuecomment-955057492
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143741-to-release-21.05 origin/release-21.05
cd .worktree/backport-143741-to-release-21.05
git checkout -b backport-143741-to-release-21.05
ancref=$(git merge-base 080ef1637dbd19a969a3353ce6fc304a5bcefcb8 8dae7bc0f54b8f2ef7fde4727f190d137c94ad0b)
git cherry-pick -x $ancref..8dae7bc0f54b8f2ef7fde4727f190d137c94ad0b
```
