From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: 0.3.6 -> 0.3.7
Date: Sat, 22 Oct 2022 07:22:35 +0000
Message-ID: <196926.c1287658620@nixpkgs.nixlore.dev>
In-Reply-To: <196926@nixpkgs.nixlore.dev>
References: <196926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196926#issuecomment-1287658620
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196926-to-release-22.05 origin/release-22.05
cd .worktree/backport-196926-to-release-22.05
git checkout -b backport-196926-to-release-22.05
ancref=$(git merge-base 5a1a454d366d84f98b8d2ee6537fdf2f16b79037 7cc6331d10b5a1471fcd7217e0c723e152759544)
git cherry-pick -x $ancref..7cc6331d10b5a1471fcd7217e0c723e152759544
```
