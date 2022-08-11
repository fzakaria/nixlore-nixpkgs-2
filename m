From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: enable aarch64-darwin support for discord-canary
Date: Thu, 11 Aug 2022 02:58:10 +0000
Message-ID: <179379.c1211504038@nixpkgs.nixlore.dev>
In-Reply-To: <179379@nixpkgs.nixlore.dev>
References: <179379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179379#issuecomment-1211504038
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179379-to-release-22.05 origin/release-22.05
cd .worktree/backport-179379-to-release-22.05
git checkout -b backport-179379-to-release-22.05
ancref=$(git merge-base b4093a24a868708c06d93e9edf13de0b3228b9c7 b86abe5cf424b9ea6ae5a550489b17e6cc42a06e)
git cherry-pick -x $ancref..b86abe5cf424b9ea6ae5a550489b17e6cc42a06e
```
