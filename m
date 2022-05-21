From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] firefox{,-bin}: 100.0.1 -> 100.0.2; firefox-esr: 91.9.0esr -> 91.9.1esr; thunderbird{,-bin}: 91.9.0 -> 91.9.1; spidermonkey_91: 91.9.0 -> 91.9.1; firefox-devedition-bin-unwrapped: 101.0b6 -> 101.0b9
Date: Sat, 21 May 2022 03:44:55 +0000
Message-ID: <173803.c1133522906@nixpkgs.nixlore.dev>
In-Reply-To: <173803@nixpkgs.nixlore.dev>
References: <173803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173803#issuecomment-1133522906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173803-to-release-21.11 origin/release-21.11
cd .worktree/backport-173803-to-release-21.11
git checkout -b backport-173803-to-release-21.11
ancref=$(git merge-base 51717872195aabaff5ba415b55f180d0f26410fe 796a7117da9c8b282a0d8a10ce7ca15a565b5097)
git cherry-pick -x $ancref..796a7117da9c8b282a0d8a10ce7ca15a565b5097
```
