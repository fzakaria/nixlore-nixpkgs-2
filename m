From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sun, 13 Nov 2022 00:26:33 +0000
Message-ID: <200190.c1312603929@nixpkgs.nixlore.dev>
In-Reply-To: <200190@nixpkgs.nixlore.dev>
References: <200190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200190#issuecomment-1312603929
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200190-to-release-22.05 origin/release-22.05
cd .worktree/backport-200190-to-release-22.05
git checkout -b backport-200190-to-release-22.05
ancref=$(git merge-base 44e28c02bc4c8579ef225b4fa48eac77f58612a0 20bdaba8fc1d3ec76e82aabfacfd8710a4208e74)
git cherry-pick -x $ancref..20bdaba8fc1d3ec76e82aabfacfd8710a4208e74
```
