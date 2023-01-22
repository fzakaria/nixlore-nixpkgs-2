From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.7 -> 7.0.8
Date: Sun, 22 Jan 2023 14:15:41 +0000
Message-ID: <211378.c1399500501@nixpkgs.nixlore.dev>
In-Reply-To: <211378@nixpkgs.nixlore.dev>
References: <211378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211378#issuecomment-1399500501
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211378-to-release-22.11 origin/release-22.11
cd .worktree/backport-211378-to-release-22.11
git checkout -b backport-211378-to-release-22.11
ancref=$(git merge-base a5e136325868d6439b405dffbe782f5abbd0ee1a 53dbec2944c1ce0dd834269d0788cb460d8417fd)
git cherry-pick -x $ancref..53dbec2944c1ce0dd834269d0788cb460d8417fd
```
