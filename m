From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox{,-bin}: 102.0.1 -> 103.0; firefox-esr-102: 102.0.1esr -> 102.1.0esr; firefox-esr-91: 91.11.0esr -> 91.12.0esr; spidermonkey_91: 91.11.0 -> 91.12.0
Date: Tue, 26 Jul 2022 13:28:03 +0000
Message-ID: <182849.c1195484670@nixpkgs.nixlore.dev>
In-Reply-To: <182849@nixpkgs.nixlore.dev>
References: <182849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182849#issuecomment-1195484670
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182849-to-release-22.05 origin/release-22.05
cd .worktree/backport-182849-to-release-22.05
git checkout -b backport-182849-to-release-22.05
ancref=$(git merge-base 2d082d7f035bb47623f72cd5d8c08cf5b5435850 9483f20d104893dadc282ac790834686ee3864a1)
git cherry-pick -x $ancref..9483f20d104893dadc282ac790834686ee3864a1
```
