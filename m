From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.15.0 -> 16.16.0
Date: Sat, 23 Jul 2022 17:12:56 +0000
Message-ID: <182431.c1193157736@nixpkgs.nixlore.dev>
In-Reply-To: <182431@nixpkgs.nixlore.dev>
References: <182431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182431#issuecomment-1193157736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182431-to-release-22.05 origin/release-22.05
cd .worktree/backport-182431-to-release-22.05
git checkout -b backport-182431-to-release-22.05
ancref=$(git merge-base 2d372784634e224c5a629d80a19705af655fbc7d 37580d6187057ee9a8fbce185f4b6e6e708a2316)
git cherry-pick -x $ancref..37580d6187057ee9a8fbce185f4b6e6e708a2316
```
