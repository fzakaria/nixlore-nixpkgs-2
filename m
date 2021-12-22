From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] Fix some places where python2 packages fail to evaluate.
Date: Wed, 22 Dec 2021 09:18:33 +0000
Message-ID: <148329.c999415867@nixpkgs.nixlore.dev>
In-Reply-To: <148329@nixpkgs.nixlore.dev>
References: <148329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148329#issuecomment-999415867
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-148329-to-release-21.11 origin/release-21.11
cd .worktree/backport-148329-to-release-21.11
git checkout -b backport-148329-to-release-21.11
ancref=$(git merge-base a898a9d1f0503d3b2c66a5bbf8ac459003d3c843 be0ecaaf010d615f44e1315ed7a56b1283aa231e)
git cherry-pick -x $ancref..be0ecaaf010d615f44e1315ed7a56b1283aa231e
```
