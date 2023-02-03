From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{8,11,17},openjfx{11,17,19}: bumps
Date: Fri, 03 Feb 2023 21:00:50 +0000
Message-ID: <214285.c1416397307@nixpkgs.nixlore.dev>
In-Reply-To: <214285@nixpkgs.nixlore.dev>
References: <214285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214285#issuecomment-1416397307
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-214285-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-214285-to-staging-22.11
git checkout -b backport-214285-to-staging-22.11
ancref=$(git merge-base 1099adf48ba534db964b0db6705dd393e31e4b73 0685060feb087e8ebbd415bb5c79fba702ba0f22)
git cherry-pick -x $ancref..0685060feb087e8ebbd415bb5c79fba702ba0f22
```
