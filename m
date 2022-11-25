From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.40.2 -> 2.40.3
Date: Fri, 25 Nov 2022 09:33:44 +0000
Message-ID: <202731.c1327211926@nixpkgs.nixlore.dev>
In-Reply-To: <202731@nixpkgs.nixlore.dev>
References: <202731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202731#issuecomment-1327211926
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-202731-to-release-22.11 origin/release-22.11
cd .worktree/backport-202731-to-release-22.11
git checkout -b backport-202731-to-release-22.11
ancref=$(git merge-base 27ccd29078f974ddbdd7edc8e38c8c8ae003c877 55ac6bb67b36945a755ce17769f74bd3c9cc1206)
git cherry-pick -x $ancref..55ac6bb67b36945a755ce17769f74bd3c9cc1206
```
