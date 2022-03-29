From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Tue, 29 Mar 2022 22:10:36 +0000
Message-ID: <165964.c1082419765@nixpkgs.nixlore.dev>
In-Reply-To: <165964@nixpkgs.nixlore.dev>
References: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964#issuecomment-1082419765
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165964-to-release-21.11 origin/release-21.11
cd .worktree/backport-165964-to-release-21.11
git checkout -b backport-165964-to-release-21.11
ancref=$(git merge-base 4e6f36cc07572bb6755c15239bda3528c6408644 6cdf69546b32b657fd64e9d2aa48d4a25c809fef)
git cherry-pick -x $ancref..6cdf69546b32b657fd64e9d2aa48d4a25c809fef
```
