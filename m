From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: 1.1.1 -> 1.2.0
Date: Sat, 03 Dec 2022 22:17:12 +0000
Message-ID: <204337.c1336268422@nixpkgs.nixlore.dev>
In-Reply-To: <204337@nixpkgs.nixlore.dev>
References: <204337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204337#issuecomment-1336268422
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-204337-to-release-22.11 origin/release-22.11
cd .worktree/backport-204337-to-release-22.11
git checkout -b backport-204337-to-release-22.11
ancref=$(git merge-base f8be62c5ced7acd1f0ad03b283d3a24f0604557c 6b1c965f4803c37f575411ff022a4d461ae8fd36)
git cherry-pick -x $ancref..6b1c965f4803c37f575411ff022a4d461ae8fd36
```
