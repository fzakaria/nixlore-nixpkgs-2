From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 110.0.5481.177 -> 111.0.5563.65
Date: Thu, 09 Mar 2023 22:41:53 +0000
Message-ID: <220388.c1462926961@nixpkgs.nixlore.dev>
In-Reply-To: <220388@nixpkgs.nixlore.dev>
References: <220388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220388#issuecomment-1462926961
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220388-to-release-22.11 origin/release-22.11
cd .worktree/backport-220388-to-release-22.11
git checkout -b backport-220388-to-release-22.11
ancref=$(git merge-base a01701dd67e85c483cb623ff15b58a7a1abcab68 175a86d3b654afcfb6d98598c3abca5f436f35fb)
git cherry-pick -x $ancref..175a86d3b654afcfb6d98598c3abca5f436f35fb
```
