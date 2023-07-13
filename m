From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build gcc parallel and reproducible
Date: Thu, 13 Jul 2023 05:19:19 +0000
Message-ID: <237577.c1633562893@nixpkgs.nixlore.dev>
In-Reply-To: <237577@nixpkgs.nixlore.dev>
References: <237577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237577#issuecomment-1633562893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237577-to-release-23.05 origin/release-23.05
cd .worktree/backport-237577-to-release-23.05
git checkout -b backport-237577-to-release-23.05
ancref=$(git merge-base d7d5b4188282c20c9ffb306361ac68ec349665c9 f6a7658c518cf6d2611a9e34b6a53b38d9ec52e8)
git cherry-pick -x $ancref..f6a7658c518cf6d2611a9e34b6a53b38d9ec52e8
```
