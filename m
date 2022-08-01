From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-43 -> 7.1.0-44
Date: Mon, 01 Aug 2022 19:42:34 +0000
Message-ID: <182819.c1201637374@nixpkgs.nixlore.dev>
In-Reply-To: <182819@nixpkgs.nixlore.dev>
References: <182819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182819#issuecomment-1201637374
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182819-to-release-22.05 origin/release-22.05
cd .worktree/backport-182819-to-release-22.05
git checkout -b backport-182819-to-release-22.05
ancref=$(git merge-base b83b40f41b3b9308be1d454b4ad4f5629707f022 25a8587508a594078d28580bef1879d578ba5b8a)
git cherry-pick -x $ancref..25a8587508a594078d28580bef1879d578ba5b8a
```
