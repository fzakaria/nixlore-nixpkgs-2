From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.0-rc4 -> 2.2.0-rc5
Date: Wed, 11 Oct 2023 21:04:11 +0000
Message-ID: <259625.c1758538798@nixpkgs.nixlore.dev>
In-Reply-To: <259625@nixpkgs.nixlore.dev>
References: <259625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259625#issuecomment-1758538798
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-259625-to-release-23.05 origin/release-23.05
cd .worktree/backport-259625-to-release-23.05
git checkout -b backport-259625-to-release-23.05
ancref=$(git merge-base 36aa2d9072233ff2a27f8643a3b64b42a7a079a3 37c7768047edc6c6f5acb0bbe513d2ce31da2aa8)
git cherry-pick -x $ancref..37c7768047edc6c6f5acb0bbe513d2ce31da2aa8
```
