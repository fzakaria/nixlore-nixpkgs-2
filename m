From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: detect and error out when generating an empty cache
Date: Thu, 23 Nov 2023 12:55:36 +0000
Message-ID: <243458.c1824391906@nixpkgs.nixlore.dev>
In-Reply-To: <243458@nixpkgs.nixlore.dev>
References: <243458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243458#issuecomment-1824391906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243458-to-release-23.05 origin/release-23.05
cd .worktree/backport-243458-to-release-23.05
git switch --create backport-243458-to-release-23.05
git cherry-pick -x ec51a56dfc26f29b6ae3183b5e3132d529e01678 05dc145e807dd0f04c7057c2f433ab4abc105e0a 8e3009d95c3334369a59ac9b02dab4393bb7c1c7
```
