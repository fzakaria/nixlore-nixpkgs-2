From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: unstable-2022-09-24 -> 0.1.0
Date: Sun, 16 Oct 2022 01:39:45 +0000
Message-ID: <196181.c1279868750@nixpkgs.nixlore.dev>
In-Reply-To: <196181@nixpkgs.nixlore.dev>
References: <196181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196181#issuecomment-1279868750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196181-to-release-22.05 origin/release-22.05
cd .worktree/backport-196181-to-release-22.05
git checkout -b backport-196181-to-release-22.05
ancref=$(git merge-base 6157a46887a515b8de82523cf0f8e1b7343d27ee 84019db8efe1ad5d97c1bf18c29769d1caf631ec)
git cherry-pick -x $ancref..84019db8efe1ad5d97c1bf18c29769d1caf631ec
```
