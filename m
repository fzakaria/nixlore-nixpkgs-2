From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix on wayland systems
Date: Fri, 01 Sep 2023 06:49:31 +0000
Message-ID: <181418.c1702255610@nixpkgs.nixlore.dev>
In-Reply-To: <181418@nixpkgs.nixlore.dev>
References: <181418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181418#issuecomment-1702255610
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-181418-to-release-23.05 origin/release-23.05
cd .worktree/backport-181418-to-release-23.05
git checkout -b backport-181418-to-release-23.05
ancref=$(git merge-base 8d28fdd57af396b622beeaf22450996e7c824bcd 38f8a4d71c05f41bbe6193d340777a317bed5171)
git cherry-pick -x $ancref..38f8a4d71c05f41bbe6193d340777a317bed5171
```
