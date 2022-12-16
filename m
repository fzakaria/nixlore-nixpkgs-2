From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 22.1.5 -> 22.1.6
Date: Fri, 16 Dec 2022 11:11:20 +0000
Message-ID: <206193.c1354572822@nixpkgs.nixlore.dev>
In-Reply-To: <206193@nixpkgs.nixlore.dev>
References: <206193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206193#issuecomment-1354572822
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206193-to-release-22.11 origin/release-22.11
cd .worktree/backport-206193-to-release-22.11
git checkout -b backport-206193-to-release-22.11
ancref=$(git merge-base 3f4db5189529ad467f98941cd616ccb38a0378aa 6a2f790f7a285f03a7f818cee8af89e145e20362)
git cherry-pick -x $ancref..6a2f790f7a285f03a7f818cee8af89e145e20362
```
