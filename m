From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.1 -> 3.2.3
Date: Tue, 15 Aug 2023 02:45:54 +0000
Message-ID: <249094.c1678352487@nixpkgs.nixlore.dev>
In-Reply-To: <249094@nixpkgs.nixlore.dev>
References: <249094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249094#issuecomment-1678352487
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249094-to-release-23.05 origin/release-23.05
cd .worktree/backport-249094-to-release-23.05
git checkout -b backport-249094-to-release-23.05
ancref=$(git merge-base 848219e767d29102979429a39a3d29e9eb533164 810ec794359b1aa7439b337796a8d364b92b9b4e)
git cherry-pick -x $ancref..810ec794359b1aa7439b337796a8d364b92b9b4e
```
