From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnswlib: add patch for CVE-2023-37365
Date: Mon, 21 Aug 2023 00:40:31 +0000
Message-ID: <250421.c1685455324@nixpkgs.nixlore.dev>
In-Reply-To: <250421@nixpkgs.nixlore.dev>
References: <250421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250421#issuecomment-1685455324
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250421-to-release-23.05 origin/release-23.05
cd .worktree/backport-250421-to-release-23.05
git checkout -b backport-250421-to-release-23.05
ancref=$(git merge-base 2e86fdebc66541da285e6e821352accf4d9797f5 781822bc8f0f30be361504a0d3a92faacce7cebf)
git cherry-pick -x $ancref..781822bc8f0f30be361504a0d3a92faacce7cebf
```
