From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.3.0 -> 3.3.1
Date: Tue, 01 Jun 2021 18:19:40 +0000
Message-ID: <125265.c852345520@nixpkgs.nixlore.dev>
In-Reply-To: <125265@nixpkgs.nixlore.dev>
References: <125265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125265#issuecomment-852345520
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125265-to-release-21.05 origin/release-21.05
cd .worktree/backport-125265-to-release-21.05
git checkout -b backport-125265-to-release-21.05
ancref=$(git merge-base ab0d28758e9fe82a13c0c2f96063727d4f54ecb4 7ed1077157d9726980bbffd19890a2ecf21af3f2)
git cherry-pick -x $ancref..7ed1077157d9726980bbffd19890a2ecf21af3f2
```
