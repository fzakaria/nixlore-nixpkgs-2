From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 2023-02-06 updates
Date: Thu, 16 Feb 2023 17:41:07 +0000
Message-ID: <215323.c1433468772@nixpkgs.nixlore.dev>
In-Reply-To: <215323@nixpkgs.nixlore.dev>
References: <215323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215323#issuecomment-1433468772
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215323-to-release-22.11 origin/release-22.11
cd .worktree/backport-215323-to-release-22.11
git checkout -b backport-215323-to-release-22.11
ancref=$(git merge-base 69de4ddc4b722701a6ba3fff70c537750eb250b3 bfe3e5fc15494afbc0d5bd6ce681783de4846926)
git cherry-pick -x $ancref..bfe3e5fc15494afbc0d5bd6ce681783de4846926
```
