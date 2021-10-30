From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 95.0.4638.54 -> 95.0.4638.69
Date: Sat, 30 Oct 2021 09:28:58 +0000
Message-ID: <143742.c955180288@nixpkgs.nixlore.dev>
In-Reply-To: <143742@nixpkgs.nixlore.dev>
References: <143742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143742#issuecomment-955180288
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143742-to-release-21.05 origin/release-21.05
cd .worktree/backport-143742-to-release-21.05
git checkout -b backport-143742-to-release-21.05
ancref=$(git merge-base 080ef1637dbd19a969a3353ce6fc304a5bcefcb8 d71409c0de694ecbefa05d78a53adefcbb46a72b)
git cherry-pick -x $ancref..d71409c0de694ecbefa05d78a53adefcbb46a72b
```
