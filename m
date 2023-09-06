From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.14.0-bb39 -> 102.15.0-bb40
Date: Wed, 06 Sep 2023 16:59:12 +0000
Message-ID: <253635.c1708770316@nixpkgs.nixlore.dev>
In-Reply-To: <253635@nixpkgs.nixlore.dev>
References: <253635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253635#issuecomment-1708770316
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253635-to-release-23.05 origin/release-23.05
cd .worktree/backport-253635-to-release-23.05
git checkout -b backport-253635-to-release-23.05
ancref=$(git merge-base 67160d51febe0e1c99bbcc0cfb58e38f5cfd153b 7a54eafe099d992fe9ccac214a8b2e2e76cd2b28)
git cherry-pick -x $ancref..7a54eafe099d992fe9ccac214a8b2e2e76cd2b28
```
