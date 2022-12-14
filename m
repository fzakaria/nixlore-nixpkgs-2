From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs-{16,18,19}_x: backport `npm pack` fixes from npm v9
Date: Wed, 14 Dec 2022 00:46:59 +0000
Message-ID: <205208.c1350187420@nixpkgs.nixlore.dev>
In-Reply-To: <205208@nixpkgs.nixlore.dev>
References: <205208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205208#issuecomment-1350187420
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-205208-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-205208-to-staging-22.11
git checkout -b backport-205208-to-staging-22.11
ancref=$(git merge-base 54cd3a359f20a860b5eb8a6eaea38bffbc945d60 27f17c486b3fb6884646616285e1320ee5736a0e)
git cherry-pick -x $ancref..27f17c486b3fb6884646616285e1320ee5736a0e
```
