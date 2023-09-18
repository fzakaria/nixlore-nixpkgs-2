From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.115.2 -> 3.118.7
Date: Mon, 18 Sep 2023 13:11:54 +0000
Message-ID: <255335.c1723381933@nixpkgs.nixlore.dev>
In-Reply-To: <255335@nixpkgs.nixlore.dev>
References: <255335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255335#issuecomment-1723381933
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255335-to-release-23.05 origin/release-23.05
cd .worktree/backport-255335-to-release-23.05
git checkout -b backport-255335-to-release-23.05
ancref=$(git merge-base 1f832ad576664a67dbccf4de9a24050ee06b6221 81ece58802e8dbdfe6fe031fe37c444b2c554345)
git cherry-pick -x $ancref..81ece58802e8dbdfe6fe031fe37c444b2c554345
```
