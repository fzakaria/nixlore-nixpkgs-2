From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: include udev as a runtime dependency
Date: Thu, 31 Aug 2023 00:50:17 +0000
Message-ID: <252425.c1700119618@nixpkgs.nixlore.dev>
In-Reply-To: <252425@nixpkgs.nixlore.dev>
References: <252425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252425#issuecomment-1700119618
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252425-to-release-23.05 origin/release-23.05
cd .worktree/backport-252425-to-release-23.05
git checkout -b backport-252425-to-release-23.05
ancref=$(git merge-base 8d08185fb1cab5a1113bce29d8e0e9fc0754ee8b 7bf7c4049a38847d4bd27be28380b34802ed5bb1)
git cherry-pick -x $ancref..7bf7c4049a38847d4bd27be28380b34802ed5bb1
```
