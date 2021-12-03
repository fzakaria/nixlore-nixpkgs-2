From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: 1.4.3 -> 1.4.4
Date: Fri, 03 Dec 2021 14:11:36 +0000
Message-ID: <148432.c985552046@nixpkgs.nixlore.dev>
In-Reply-To: <148432@nixpkgs.nixlore.dev>
References: <148432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148432#issuecomment-985552046
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-148432-to-release-21.05 origin/release-21.05
cd .worktree/backport-148432-to-release-21.05
git checkout -b backport-148432-to-release-21.05
ancref=$(git merge-base c71f061c68ba8ce53471b767d5049cbd0f3d8490 8500a748bb7d941e40768a07988082ae94fd6c16)
git cherry-pick -x $ancref..8500a748bb7d941e40768a07988082ae94fd6c16
```
