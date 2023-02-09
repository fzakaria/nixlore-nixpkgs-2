From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: backport fix for static linking
Date: Thu, 09 Feb 2023 17:03:18 +0000
Message-ID: <212540.c1424520893@nixpkgs.nixlore.dev>
In-Reply-To: <212540@nixpkgs.nixlore.dev>
References: <212540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212540#issuecomment-1424520893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-212540-to-release-22.11 origin/release-22.11
cd .worktree/backport-212540-to-release-22.11
git checkout -b backport-212540-to-release-22.11
ancref=$(git merge-base 98f981942ed81379de1febee48cd2617a3ba07a0 201148d02bd106c593d1def08d05bb410e5c669b)
git cherry-pick -x $ancref..201148d02bd106c593d1def08d05bb410e5c669b
```
