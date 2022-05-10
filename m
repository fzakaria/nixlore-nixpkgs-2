From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elisp updates
Date: Tue, 10 May 2022 00:54:38 +0000
Message-ID: <172120.c1121740644@nixpkgs.nixlore.dev>
In-Reply-To: <172120@nixpkgs.nixlore.dev>
References: <172120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172120#issuecomment-1121740644
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172120-to-release-21.11 origin/release-21.11
cd .worktree/backport-172120-to-release-21.11
git checkout -b backport-172120-to-release-21.11
ancref=$(git merge-base 58585adbcd7fa9889d3d3731fc9c1766317dec77 a7efe866345bbeb7f27ab7495176e1c557f8b32b)
git cherry-pick -x $ancref..a7efe866345bbeb7f27ab7495176e1c557f8b32b
```
