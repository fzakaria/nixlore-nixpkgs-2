From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma: 2.5.2 -> 2.5.4
Date: Mon, 07 Aug 2023 22:42:13 +0000
Message-ID: <247422.c1668667113@nixpkgs.nixlore.dev>
In-Reply-To: <247422@nixpkgs.nixlore.dev>
References: <247422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247422#issuecomment-1668667113
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247422-to-release-23.05 origin/release-23.05
cd .worktree/backport-247422-to-release-23.05
git checkout -b backport-247422-to-release-23.05
ancref=$(git merge-base 97bd658852ce0efbdc4d9ca84ad466a4cbfb1cf4 c61c92e5eff0893c07f12c593d0b91220f4e7293)
git cherry-pick -x $ancref..c61c92e5eff0893c07f12c593d0b91220f4e7293
```
