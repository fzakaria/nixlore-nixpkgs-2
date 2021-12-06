From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-16 -> 7.1.0-17
Date: Mon, 06 Dec 2021 04:14:01 +0000
Message-ID: <148791.c986422214@nixpkgs.nixlore.dev>
In-Reply-To: <148791@nixpkgs.nixlore.dev>
References: <148791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148791#issuecomment-986422214
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-148791-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-148791-to-staging-21.05
git checkout -b backport-148791-to-staging-21.05
ancref=$(git merge-base f533abd4fbdf98caacc319839977430290e82e90 7617df63c2869e51cbbb323078c2c8e0c93b9d2c)
git cherry-pick -x $ancref..7617df63c2869e51cbbb323078c2c8e0c93b9d2c
```
