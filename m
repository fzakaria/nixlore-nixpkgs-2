From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.57.0 -> 1.57.1
Date: Wed, 23 Jun 2021 06:51:28 +0000
Message-ID: <127279.c866577842@nixpkgs.nixlore.dev>
In-Reply-To: <127279@nixpkgs.nixlore.dev>
References: <127279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127279#issuecomment-866577842
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127279-to-release-21.05 origin/release-21.05
cd .worktree/backport-127279-to-release-21.05
git checkout -b backport-127279-to-release-21.05
ancref=$(git merge-base 34d8d085cad24649e33bf0952d0af91213e32e9c 0d0149f10b2c163204c45da29156cf08812dc777)
git cherry-pick -x $ancref..0d0149f10b2c163204c45da29156cf08812dc777
```
