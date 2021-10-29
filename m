From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.21.0 -> 5.22.0
Date: Fri, 29 Oct 2021 21:05:13 +0000
Message-ID: <143458.c955047348@nixpkgs.nixlore.dev>
In-Reply-To: <143458@nixpkgs.nixlore.dev>
References: <143458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143458#issuecomment-955047348
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143458-to-release-21.05 origin/release-21.05
cd .worktree/backport-143458-to-release-21.05
git checkout -b backport-143458-to-release-21.05
ancref=$(git merge-base 55495f7428c39117b02619b7eb3b2db1c14c015b dd4f21bf84b9cef048bf6fd5bfc0ec82e3bd460b)
git cherry-pick -x $ancref..dd4f21bf84b9cef048bf6fd5bfc0ec82e3bd460b
```
