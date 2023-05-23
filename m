From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: prevent grammars referencing sources
Date: Tue, 23 May 2023 10:13:17 +0000
Message-ID: <233580.c1558980663@nixpkgs.nixlore.dev>
In-Reply-To: <233580@nixpkgs.nixlore.dev>
References: <233580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233580#issuecomment-1558980663
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-233580-to-release-23.05 origin/release-23.05
cd .worktree/backport-233580-to-release-23.05
git checkout -b backport-233580-to-release-23.05
ancref=$(git merge-base 26a9467de9933d2dc8f983c75b2d3f2cd2342a0f 377773de0f40c031aec0fc25edfd5e7e2908f608)
git cherry-pick -x $ancref..377773de0f40c031aec0fc25edfd5e7e2908f608
```
