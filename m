From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: 1.16.5r771 -> 1.17.1r97
Date: Mon, 12 Jul 2021 01:32:34 +0000
Message-ID: <129870.c877906583@nixpkgs.nixlore.dev>
In-Reply-To: <129870@nixpkgs.nixlore.dev>
References: <129870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129870#issuecomment-877906583
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129870-to-release-21.05 origin/release-21.05
cd .worktree/backport-129870-to-release-21.05
git checkout -b backport-129870-to-release-21.05
ancref=$(git merge-base fb45fa64ae3460d6bd2701ab5a6c4512d781f166 b18a3d0583f1c262845dd30761922fa5761693ca)
git cherry-pick -x $ancref..b18a3d0583f1c262845dd30761922fa5761693ca
```
