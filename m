From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud: 27.0.1 -> 27.0.2, 26.0.4 -> 26.0.5, 25.0.9 -> 25.0.10; update apps
Date: Tue, 15 Aug 2023 20:37:00 +0000
Message-ID: <249123.c1679576063@nixpkgs.nixlore.dev>
In-Reply-To: <249123@nixpkgs.nixlore.dev>
References: <249123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249123#issuecomment-1679576063
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249123-to-release-23.05 origin/release-23.05
cd .worktree/backport-249123-to-release-23.05
git checkout -b backport-249123-to-release-23.05
ancref=$(git merge-base 7802cfcdb87e02e8177e893971aca9682e1dca71 519c64b1be76fccf0a2722c011509aeae506d638)
git cherry-pick -x $ancref..519c64b1be76fccf0a2722c011509aeae506d638
```
