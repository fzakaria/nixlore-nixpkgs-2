From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-shared: update source hash, seafile-client: update source hash
Date: Sat, 03 Jul 2021 19:10:05 +0000
Message-ID: <129111.c873456323@nixpkgs.nixlore.dev>
In-Reply-To: <129111@nixpkgs.nixlore.dev>
References: <129111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129111#issuecomment-873456323
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129111-to-release-21.05 origin/release-21.05
cd .worktree/backport-129111-to-release-21.05
git checkout -b backport-129111-to-release-21.05
ancref=$(git merge-base f78a648abc241a4b233b67d880914eed7680f517 1a4c9851c2b79c4d181d9c306476714ce6a217c9)
git cherry-pick -x $ancref..1a4c9851c2b79c4d181d9c306476714ce6a217c9
```
