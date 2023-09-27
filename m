From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 4.4.1 -> 4.5.1
Date: Wed, 27 Sep 2023 10:03:28 +0000
Message-ID: <257423.c1737094641@nixpkgs.nixlore.dev>
In-Reply-To: <257423@nixpkgs.nixlore.dev>
References: <257423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257423#issuecomment-1737094641
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257423-to-release-23.05 origin/release-23.05
cd .worktree/backport-257423-to-release-23.05
git checkout -b backport-257423-to-release-23.05
ancref=$(git merge-base d76e8633bfe92a60e59aa1b4074c65f0bee436a9 3ba4996d21857d883046553549f13bdc34022ee7)
git cherry-pick -x $ancref..3ba4996d21857d883046553549f13bdc34022ee7
```
