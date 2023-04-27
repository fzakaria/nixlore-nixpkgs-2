From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: Patch for Linux kernel 6.3
Date: Thu, 27 Apr 2023 03:27:32 +0000
Message-ID: <228217.c1524597818@nixpkgs.nixlore.dev>
In-Reply-To: <228217@nixpkgs.nixlore.dev>
References: <228217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228217#issuecomment-1524597818
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-228217-to-release-22.11 origin/release-22.11
cd .worktree/backport-228217-to-release-22.11
git checkout -b backport-228217-to-release-22.11
ancref=$(git merge-base d4bde02d3204f05d07ddade9fcb5efe3c86866f2 4f95246acc8133aebe2e4c791bb0168398537442)
git cherry-pick -x $ancref..4f95246acc8133aebe2e4c791bb0168398537442
```
