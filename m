From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: (mostly) remove dependency on libXss.so
Date: Sun, 15 May 2022 17:54:51 +0000
Message-ID: <172961.c1126986774@nixpkgs.nixlore.dev>
In-Reply-To: <172961@nixpkgs.nixlore.dev>
References: <172961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172961#issuecomment-1126986774
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172961-to-release-21.11 origin/release-21.11
cd .worktree/backport-172961-to-release-21.11
git checkout -b backport-172961-to-release-21.11
ancref=$(git merge-base 4e6f7cd4a862453abf2478561157abc84bbffd2b f26abaa2ef8d4f17d79ef60a4f4a1389d840b7f8)
git cherry-pick -x $ancref..f26abaa2ef8d4f17d79ef60a4f4a1389d840b7f8
```
