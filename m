From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Tue, 22 Mar 2022 23:53:10 +0000
Message-ID: <153658.c1075762946@nixpkgs.nixlore.dev>
In-Reply-To: <153658@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#issuecomment-1075762946
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153658-to-release-21.11 origin/release-21.11
cd .worktree/backport-153658-to-release-21.11
git checkout -b backport-153658-to-release-21.11
ancref=$(git merge-base b3bc6deb17db278ecdf3c13721524a7f528b8236 774f7656d4bfd778803187a70867a66fca0638da)
git cherry-pick -x $ancref..774f7656d4bfd778803187a70867a66fca0638da
```
