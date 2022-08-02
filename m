From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-44 -> 7.1.0-45
Date: Tue, 02 Aug 2022 21:27:40 +0000
Message-ID: <184861.c1203231229@nixpkgs.nixlore.dev>
In-Reply-To: <184861@nixpkgs.nixlore.dev>
References: <184861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184861#issuecomment-1203231229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184861-to-release-22.05 origin/release-22.05
cd .worktree/backport-184861-to-release-22.05
git checkout -b backport-184861-to-release-22.05
ancref=$(git merge-base 53fed955c3b819e6c7fef78a6939ffc9613fd547 305eb886a37ecd08e496ec02266181be43b94460)
git cherry-pick -x $ancref..305eb886a37ecd08e496ec02266181be43b94460
```
