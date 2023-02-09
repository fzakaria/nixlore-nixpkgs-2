From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 109.0.5414.120 -> 110.0.5481.78
Date: Thu, 09 Feb 2023 23:14:00 +0000
Message-ID: <215509.c1424964942@nixpkgs.nixlore.dev>
In-Reply-To: <215509@nixpkgs.nixlore.dev>
References: <215509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215509#issuecomment-1424964942
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215509-to-release-22.11 origin/release-22.11
cd .worktree/backport-215509-to-release-22.11
git checkout -b backport-215509-to-release-22.11
ancref=$(git merge-base ecfbe53246ac3db8e77547d38615573a40613ca5 998c3cd1ce7d6186f9931ccd9dce9e89208972a0)
git cherry-pick -x $ancref..998c3cd1ce7d6186f9931ccd9dce9e89208972a0
```
