From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.5.3 -> 1.5.5
Date: Fri, 06 Oct 2023 13:51:12 +0000
Message-ID: <258809.c1750717322@nixpkgs.nixlore.dev>
In-Reply-To: <258809@nixpkgs.nixlore.dev>
References: <258809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258809#issuecomment-1750717322
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258809-to-release-23.05 origin/release-23.05
cd .worktree/backport-258809-to-release-23.05
git checkout -b backport-258809-to-release-23.05
ancref=$(git merge-base a2eb207f45e4a14a1e3019d9e3863d1e208e2295 86d6401d3e21dee72c7e2dd54eaf070c659d321d)
git cherry-pick -x $ancref..86d6401d3e21dee72c7e2dd54eaf070c659d321d
```
