From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: 2.2.0 -> 2.2.2
Date: Thu, 29 Sep 2022 13:07:28 +0000
Message-ID: <193501.c1262253282@nixpkgs.nixlore.dev>
In-Reply-To: <193501@nixpkgs.nixlore.dev>
References: <193501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193501#issuecomment-1262253282
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193501-to-release-22.05 origin/release-22.05
cd .worktree/backport-193501-to-release-22.05
git checkout -b backport-193501-to-release-22.05
ancref=$(git merge-base bd9f4f3ae0332c546d6aa979cd832786f1b2f170 21c0142ab90a31f84a6e1ba77648cac217ba9841)
git cherry-pick -x $ancref..21c0142ab90a31f84a6e1ba77648cac217ba9841
```
