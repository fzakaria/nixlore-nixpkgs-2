From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.17 -> 0.6.18
Date: Sun, 01 May 2022 15:24:38 +0000
Message-ID: <171004.c1114265151@nixpkgs.nixlore.dev>
In-Reply-To: <171004@nixpkgs.nixlore.dev>
References: <171004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171004#issuecomment-1114265151
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171004-to-release-21.11 origin/release-21.11
cd .worktree/backport-171004-to-release-21.11
git checkout -b backport-171004-to-release-21.11
ancref=$(git merge-base 25063a99793596f659583076a5d5b22a7390fe4e 6f012370db8b7aea5e3154bb38cec435bb625207)
git cherry-pick -x $ancref..6f012370db8b7aea5e3154bb38cec435bb625207
```
