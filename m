From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests/prosody: fix test
Date: Wed, 23 Nov 2022 15:25:47 +0000
Message-ID: <202491.c1325251150@nixpkgs.nixlore.dev>
In-Reply-To: <202491@nixpkgs.nixlore.dev>
References: <202491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202491#issuecomment-1325251150
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-202491-to-release-22.11 origin/release-22.11
cd .worktree/backport-202491-to-release-22.11
git checkout -b backport-202491-to-release-22.11
ancref=$(git merge-base 2d8cbb5a215d2b854280be74e2d18f669751668c 8040c468ed9188c33fb851921327d9d9d6850f2c)
git cherry-pick -x $ancref..8040c468ed9188c33fb851921327d9d9d6850f2c
```
