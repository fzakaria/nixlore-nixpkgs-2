From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: electron_22 -> electron_23
Date: Mon, 06 Mar 2023 11:26:12 +0000
Message-ID: <219823.c1455958994@nixpkgs.nixlore.dev>
In-Reply-To: <219823@nixpkgs.nixlore.dev>
References: <219823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219823#issuecomment-1455958994
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219823-to-release-22.11 origin/release-22.11
cd .worktree/backport-219823-to-release-22.11
git checkout -b backport-219823-to-release-22.11
ancref=$(git merge-base bebc55113c2b68611ddebc7236779a1635ece703 6a0f4ed9f49415c74237560d906e3c52f3509bb8)
git cherry-pick -x $ancref..6a0f4ed9f49415c74237560d906e3c52f3509bb8
```
