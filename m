From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: read url bodies within the retry loop
Date: Thu, 12 Oct 2023 17:58:57 +0000
Message-ID: <260011.c1760102625@nixpkgs.nixlore.dev>
In-Reply-To: <260011@nixpkgs.nixlore.dev>
References: <260011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260011#issuecomment-1760102625
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260011-to-release-23.05 origin/release-23.05
cd .worktree/backport-260011-to-release-23.05
git checkout -b backport-260011-to-release-23.05
ancref=$(git merge-base a2b87a4f66f309d2f4b789fd0457f5fc5db0a9a6 554e2412e0b4a89f527786e67d568d9cf3842d80)
git cherry-pick -x $ancref..554e2412e0b4a89f527786e67d568d9cf3842d80
```
