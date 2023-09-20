From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: 5.0.4 -> 5.0.7
Date: Wed, 20 Sep 2023 04:38:48 +0000
Message-ID: <255656.c1726955685@nixpkgs.nixlore.dev>
In-Reply-To: <255656@nixpkgs.nixlore.dev>
References: <255656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255656#issuecomment-1726955685
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255656-to-release-23.05 origin/release-23.05
cd .worktree/backport-255656-to-release-23.05
git checkout -b backport-255656-to-release-23.05
ancref=$(git merge-base b4dbea193aec9cf05e63b2a1cb3aa5b23477cb8d 771000e5bd9835ed5884b0985a9bb32bcd144c89)
git cherry-pick -x $ancref..771000e5bd9835ed5884b0985a9bb32bcd144c89
```
