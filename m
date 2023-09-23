From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.29 -> 1.0.30
Date: Sat, 23 Sep 2023 07:48:12 +0000
Message-ID: <256827.c1732245431@nixpkgs.nixlore.dev>
In-Reply-To: <256827@nixpkgs.nixlore.dev>
References: <256827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256827#issuecomment-1732245431
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256827-to-release-23.05 origin/release-23.05
cd .worktree/backport-256827-to-release-23.05
git checkout -b backport-256827-to-release-23.05
ancref=$(git merge-base 0b0169e4f12a5c27d4835da8644265535a91c878 59b85ca336594bcd3b644da85d67ca0a510c8e4c)
git cherry-pick -x $ancref..59b85ca336594bcd3b644da85d67ca0a510c8e4c
```
