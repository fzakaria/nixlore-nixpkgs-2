From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.3 -> 4.8.4
Date: Wed, 20 Sep 2023 04:11:49 +0000
Message-ID: <255999.c1726918874@nixpkgs.nixlore.dev>
In-Reply-To: <255999@nixpkgs.nixlore.dev>
References: <255999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255999#issuecomment-1726918874
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255999-to-release-23.05 origin/release-23.05
cd .worktree/backport-255999-to-release-23.05
git checkout -b backport-255999-to-release-23.05
ancref=$(git merge-base 1ab0c3013048ad2cd8d3e57c1f473f44bff94f5c a371387aba8fa4bdd71c27cbfe71427aa835b48f)
git cherry-pick -x $ancref..a371387aba8fa4bdd71c27cbfe71427aa835b48f
```
