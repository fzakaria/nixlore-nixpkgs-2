From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add mastodon test
Date: Sun, 20 Mar 2022 20:06:05 +0000
Message-ID: <164715.c1073339567@nixpkgs.nixlore.dev>
In-Reply-To: <164715@nixpkgs.nixlore.dev>
References: <164715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164715#issuecomment-1073339567
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164715-to-release-21.11 origin/release-21.11
cd .worktree/backport-164715-to-release-21.11
git checkout -b backport-164715-to-release-21.11
ancref=$(git merge-base 3d48fda6f55e7eadfd7623aefab28aec1433b837 43ede7e794f1ace794311b124ee9aa6f726e7d9d)
git cherry-pick -x $ancref..43ede7e794f1ace794311b124ee9aa6f726e7d9d
```
