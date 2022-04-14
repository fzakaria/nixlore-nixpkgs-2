From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: add update-script, (no-op) update 8.4.5 -> 8.4.6
Date: Thu, 14 Apr 2022 17:23:52 +0000
Message-ID: <168623.c1099440278@nixpkgs.nixlore.dev>
In-Reply-To: <168623@nixpkgs.nixlore.dev>
References: <168623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168623#issuecomment-1099440278
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-168623-to-release-21.11 origin/release-21.11
cd .worktree/backport-168623-to-release-21.11
git checkout -b backport-168623-to-release-21.11
ancref=$(git merge-base fd9f6b602f15f14b92989a6cfadf224734d02a3e e633d427477c310891553b4218648e05da1db56c)
git cherry-pick -x $ancref..e633d427477c310891553b4218648e05da1db56c
```
