From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.4.0 -> 6.5.0
Date: Tue, 15 Mar 2022 13:20:48 +0000
Message-ID: <164262.c1067980754@nixpkgs.nixlore.dev>
In-Reply-To: <164262@nixpkgs.nixlore.dev>
References: <164262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164262#issuecomment-1067980754
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164262-to-release-21.11 origin/release-21.11
cd .worktree/backport-164262-to-release-21.11
git checkout -b backport-164262-to-release-21.11
ancref=$(git merge-base 9c0dd184928e48d66a50291a7e0ee394029166ed 53c51b7fb1c4399bdab600b6c02fa72299cab200)
git cherry-pick -x $ancref..53c51b7fb1c4399bdab600b6c02fa72299cab200
```
