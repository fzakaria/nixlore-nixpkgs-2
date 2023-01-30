From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.28.2 -> 3.28.3
Date: Mon, 30 Jan 2023 21:55:39 +0000
Message-ID: <213529.c1409411434@nixpkgs.nixlore.dev>
In-Reply-To: <213529@nixpkgs.nixlore.dev>
References: <213529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213529#issuecomment-1409411434
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-213529-to-release-22.11 origin/release-22.11
cd .worktree/backport-213529-to-release-22.11
git checkout -b backport-213529-to-release-22.11
ancref=$(git merge-base 6356b18b6f37c68c82563aa1b346ae1af861ba04 6b3986df94f19ccc5c8802044049a927b073f7f6)
git cherry-pick -x $ancref..6b3986df94f19ccc5c8802044049a927b073f7f6
```
