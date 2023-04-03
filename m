From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-galera: 26.4.13 -> 26.4.14
Date: Mon, 03 Apr 2023 11:13:09 +0000
Message-ID: <223752.c1494131967@nixpkgs.nixlore.dev>
In-Reply-To: <223752@nixpkgs.nixlore.dev>
References: <223752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223752#issuecomment-1494131967
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223752-to-release-22.11 origin/release-22.11
cd .worktree/backport-223752-to-release-22.11
git checkout -b backport-223752-to-release-22.11
ancref=$(git merge-base c9ede3f41cb44524a72a52388748dbb292c269c3 fb14301291adfd9bc67d4de9a1deb8340afa73ec)
git cherry-pick -x $ancref..fb14301291adfd9bc67d4de9a1deb8340afa73ec
```
