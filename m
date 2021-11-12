From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.1 -> 14.4.2
Date: Fri, 12 Nov 2021 13:26:19 +0000
Message-ID: <145088.c967117183@nixpkgs.nixlore.dev>
In-Reply-To: <145088@nixpkgs.nixlore.dev>
References: <145088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145088#issuecomment-967117183
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145088-to-release-21.05 origin/release-21.05
cd .worktree/backport-145088-to-release-21.05
git checkout -b backport-145088-to-release-21.05
ancref=$(git merge-base 1d30bfc9f13e31d5cb849bbbeddbb00ab9e06d65 86cfedf3e84646b5d1f80e00554118a1421595d5)
git cherry-pick -x $ancref..86cfedf3e84646b5d1f80e00554118a1421595d5
```
