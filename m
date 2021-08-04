From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: unstable-2021-06-11 -> unstable-2021-07-07
Date: Wed, 04 Aug 2021 14:23:05 +0000
Message-ID: <132599.c892702409@nixpkgs.nixlore.dev>
In-Reply-To: <132599@nixpkgs.nixlore.dev>
References: <132599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132599#issuecomment-892702409
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132599-to-release-21.05 origin/release-21.05
cd .worktree/backport-132599-to-release-21.05
git checkout -b backport-132599-to-release-21.05
ancref=$(git merge-base 5310ebc9d2cf5046af495738f49bc384d6065800 335632575cef3182d8beee6d96bf76d4cd059898)
git cherry-pick -x $ancref..335632575cef3182d8beee6d96bf76d4cd059898
```
