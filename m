From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-29 -> 7.1.0-30
Date: Fri, 22 Apr 2022 03:29:35 +0000
Message-ID: <169597.c1105967027@nixpkgs.nixlore.dev>
In-Reply-To: <169597@nixpkgs.nixlore.dev>
References: <169597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169597#issuecomment-1105967027
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169597-to-release-21.11 origin/release-21.11
cd .worktree/backport-169597-to-release-21.11
git checkout -b backport-169597-to-release-21.11
ancref=$(git merge-base fdfe3394b9a8c9b5ab78a42d8d7ba33803010da1 1200c1c3e080048b9e3d00422dbefeded54d4b3d)
git cherry-pick -x $ancref..1200c1c3e080048b9e3d00422dbefeded54d4b3d
```
