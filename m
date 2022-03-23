From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,-bin}: 98.0.1 -> 98.0.2
Date: Wed, 23 Mar 2022 05:27:41 +0000
Message-ID: <165350.c1075928196@nixpkgs.nixlore.dev>
In-Reply-To: <165350@nixpkgs.nixlore.dev>
References: <165350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165350#issuecomment-1075928196
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165350-to-release-21.11 origin/release-21.11
cd .worktree/backport-165350-to-release-21.11
git checkout -b backport-165350-to-release-21.11
ancref=$(git merge-base 3d81edb00fa427ce1b35a60e7bf44f89b41a9c42 3ec7f8d487042210c6861ea618aef73d932faac5)
git cherry-pick -x $ancref..3ec7f8d487042210c6861ea618aef73d932faac5
```
