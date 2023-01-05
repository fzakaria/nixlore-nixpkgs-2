From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.13 -> 3.22.14
Date: Thu, 05 Jan 2023 14:31:39 +0000
Message-ID: <206856.c1372293441@nixpkgs.nixlore.dev>
In-Reply-To: <206856@nixpkgs.nixlore.dev>
References: <206856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206856#issuecomment-1372293441
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206856-to-release-22.11 origin/release-22.11
cd .worktree/backport-206856-to-release-22.11
git checkout -b backport-206856-to-release-22.11
ancref=$(git merge-base a9e3b1c0f2761e0adf7c46ac8b65e5e55f52c967 b62a567b747d9e5333e292a21c6647ad03f8ab58)
git cherry-pick -x $ancref..b62a567b747d9e5333e292a21c6647ad03f8ab58
```
