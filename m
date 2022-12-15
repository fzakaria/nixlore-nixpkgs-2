From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.38.0 -> 1.39.1
Date: Thu, 15 Dec 2022 01:03:10 +0000
Message-ID: <205429.c1352421505@nixpkgs.nixlore.dev>
In-Reply-To: <205429@nixpkgs.nixlore.dev>
References: <205429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205429#issuecomment-1352421505
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-205429-to-release-22.05 origin/release-22.05
cd .worktree/backport-205429-to-release-22.05
git checkout -b backport-205429-to-release-22.05
ancref=$(git merge-base f82f0ec1b70b2879c3f3d9a1015a05c73a90a17c 8493ebc89ce5ef1de16929f7c43a494892e12e8c)
git cherry-pick -x $ancref..8493ebc89ce5ef1de16929f7c43a494892e12e8c
```
