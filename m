From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.1.4 -> 4.1.5
Date: Wed, 26 Jul 2023 14:38:17 +0000
Message-ID: <244736.c1651944206@nixpkgs.nixlore.dev>
In-Reply-To: <244736@nixpkgs.nixlore.dev>
References: <244736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244736#issuecomment-1651944206
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244736-to-release-23.05 origin/release-23.05
cd .worktree/backport-244736-to-release-23.05
git checkout -b backport-244736-to-release-23.05
ancref=$(git merge-base 9b23a95e30e0b8fd84636bad5abed51a00034b9f 19ad8f5c799a37976a5955f862943cb0c97cd5d8)
git cherry-pick -x $ancref..19ad8f5c799a37976a5955f862943cb0c97cd5d8
```
