From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: 8.0.27 -> 8.0.28
Date: Sun, 06 Feb 2022 18:07:10 +0000
Message-ID: <157386.c1030883997@nixpkgs.nixlore.dev>
In-Reply-To: <157386@nixpkgs.nixlore.dev>
References: <157386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157386#issuecomment-1030883997
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157386-to-release-21.11 origin/release-21.11
cd .worktree/backport-157386-to-release-21.11
git checkout -b backport-157386-to-release-21.11
ancref=$(git merge-base c66f3f6c5136f4e6a4288a542a3eabe9deb3cf4b b054a140f4e79dda3a556a8bf13492968c3a4f26)
git cherry-pick -x $ancref..b054a140f4e79dda3a556a8bf13492968c3a4f26
```
