From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.10.1 -> 0.13.1
Date: Mon, 31 May 2021 01:03:40 +0000
Message-ID: <124728.c851101935@nixpkgs.nixlore.dev>
In-Reply-To: <124728@nixpkgs.nixlore.dev>
References: <124728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124728#issuecomment-851101935
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124728-to-release-21.05 origin/release-21.05
cd .worktree/backport-124728-to-release-21.05
git checkout -b backport-124728-to-release-21.05
ancref=$(git merge-base 339a49503ae85b6cfd110b248010d24252d7aa45 760592a19186ae5910507649aa513d2f511237a6)
git cherry-pick -x $ancref..760592a19186ae5910507649aa513d2f511237a6
```
