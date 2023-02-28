From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernel updates 2023-02-25
Date: Tue, 28 Feb 2023 11:08:23 +0000
Message-ID: <218282.c1447989733@nixpkgs.nixlore.dev>
In-Reply-To: <218282@nixpkgs.nixlore.dev>
References: <218282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218282#issuecomment-1447989733
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218282-to-release-22.11 origin/release-22.11
cd .worktree/backport-218282-to-release-22.11
git checkout -b backport-218282-to-release-22.11
ancref=$(git merge-base 956f0390343b98739d6a9576badfd9ba201bb4e7 47ae09178b5d5369ac42b40d3f43cdf605075ac2)
git cherry-pick -x $ancref..47ae09178b5d5369ac42b40d3f43cdf605075ac2
```
