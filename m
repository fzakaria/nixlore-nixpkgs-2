From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Linux kernel updates 2022-12-16
Date: Fri, 16 Dec 2022 19:49:53 +0000
Message-ID: <206429.c1355509465@nixpkgs.nixlore.dev>
In-Reply-To: <206429@nixpkgs.nixlore.dev>
References: <206429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206429#issuecomment-1355509465
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206429-to-release-22.11 origin/release-22.11
cd .worktree/backport-206429-to-release-22.11
git checkout -b backport-206429-to-release-22.11
ancref=$(git merge-base 0381d09ae8bde8da4ae9e46c1cadc7ea694b5250 9a1c48091756febfbec9a995dddadc6a159b2fa0)
git cherry-pick -x $ancref..9a1c48091756febfbec9a995dddadc6a159b2fa0
```
