From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: 0.22.1 -> 0.24.0
Date: Thu, 26 Oct 2023 10:27:21 +0000
Message-ID: <260868.c1780844732@nixpkgs.nixlore.dev>
In-Reply-To: <260868@nixpkgs.nixlore.dev>
References: <260868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260868#issuecomment-1780844732
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260868-to-release-23.05 origin/release-23.05
cd .worktree/backport-260868-to-release-23.05
git checkout -b backport-260868-to-release-23.05
ancref=$(git merge-base 39dee48a5c56aaf3b11c6a050d3347555960e1c1 dd8a65bb797c23e339720408ac7c5069f2cd5e8e)
git cherry-pick -x $ancref..dd8a65bb797c23e339720408ac7c5069f2cd5e8e
```
