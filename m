From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.runNixOSTest: init
Date: Fri, 12 May 2023 14:05:05 +0000
Message-ID: <225313.c1545803066@nixpkgs.nixlore.dev>
In-Reply-To: <225313@nixpkgs.nixlore.dev>
References: <225313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225313#issuecomment-1545803066
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225313-to-release-22.11 origin/release-22.11
cd .worktree/backport-225313-to-release-22.11
git checkout -b backport-225313-to-release-22.11
ancref=$(git merge-base 6948ef4deff7a72ebe5242244bd3730e8542b925 ac1134f321b60f9e27ab0d973a4544480acc0709)
git cherry-pick -x $ancref..ac1134f321b60f9e27ab0d973a4544480acc0709
```
